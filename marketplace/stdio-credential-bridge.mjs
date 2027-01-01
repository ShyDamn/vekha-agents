import {spawnSync} from 'node:child_process';
import {fileURLToPath, pathToFileURL} from 'node:url';
import {dirname, join} from 'node:path';
import {createBridge, serveStdio} from '../claude-desktop/server/index.mjs';

const credentialPattern = /^vkh_[A-Za-z0-9_-]{43}$/;
const referencePattern = /^[a-z][a-z0-9_-]{0,31}$/;
const scriptPath = join(dirname(fileURLToPath(import.meta.url)), 'Vekha-LocalCredential.ps1');

function validReference(reference) {
  if (typeof reference !== 'string' || !referencePattern.test(reference)) throw new Error('Invalid credential reference.');
  return reference;
}

export function resolveStoredCredential(reference, run = spawnSync) {
  const safeReference = validReference(reference);
  const result = run('powershell.exe', [
    '-NoLogo', '-NoProfile', '-NonInteractive', '-File', scriptPath,
    '-Action', 'Get', '-Reference', safeReference,
  ], {encoding: 'utf8', windowsHide: true, maxBuffer: 16 * 1024});
  if (result.error || result.status !== 0 || !credentialPattern.test(String(result.stdout ?? '').trim())) {
    throw new Error('Vekha credential unavailable. Store a key for this reference first.');
  }
  return String(result.stdout).trim();
}

export async function createCredentialedBridge({reference, resolveCredential = resolveStoredCredential, request = fetch}) {
  const safeReference = validReference(reference);
  const token = await resolveCredential(safeReference);
  if (typeof token !== 'string' || !credentialPattern.test(token)) {
    throw new Error('Vekha credential unavailable. Store a key for this reference first.');
  }
  return createBridge(token, request);
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  try {
    const bridge = await createCredentialedBridge({reference: process.env.VEKHA_CREDENTIAL_REF});
    serveStdio(bridge);
  } catch {
    process.stderr.write('Vekha credential unavailable. Run Vekha-LocalCredential.ps1 Set with this reference.\n');
    process.exitCode = 1;
  }
}
