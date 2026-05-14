const isDev = import.meta.env.DEV;

const getEnvVar = (key: string, fallback: string = ""): string => {
    const value = isDev ? import.meta.env[key] : window.__ENV__?.[key];

    if (value === undefined) {
        console.warn(`[env] Missing variable: ${key}`);
        return fallback;
    }

    return value;
};

const getJSON = <T = unknown[]>(key: string, fallback: T = [] as T): T => {
    try {
        const value = getEnvVar(key);
        return value ? JSON.parse(value) : fallback;
    } catch {
        return fallback;
    }
};

const env = {
    VITE_URL_GATEWAY: getEnvVar("VITE_URL_GATEWAY"),
};

export default env;
