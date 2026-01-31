const endpoint = {
  http: {
    devnet: 'http://api.devnet.trezoa.com',
    testnet: 'http://api.testnet.trezoa.com',
    'mainnet-beta': 'http://api.mainnet-beta.trezoa.com',
  },
  https: {
    devnet: 'https://api.devnet.trezoa.com',
    testnet: 'https://api.testnet.trezoa.com',
    'mainnet-beta': 'https://api.mainnet-beta.trezoa.com',
  },
};

export type Cluster = 'devnet' | 'testnet' | 'mainnet-beta';

/**
 * Retrieves the RPC API URL for the specified cluster
 */
export function clusterApiUrl(cluster?: Cluster, tls?: boolean): string {
  const key = tls === false ? 'http' : 'https';

  if (!cluster) {
    return endpoint[key]['devnet'];
  }

  const url = endpoint[key][cluster];
  if (!url) {
    throw new Error(`Unknown ${key} cluster: ${cluster}`);
  }
  return url;
}
