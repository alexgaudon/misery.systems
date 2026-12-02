export type RuntimeEnv = {
    nodeName: string | undefined;
};

export function getRuntimeEnv(): RuntimeEnv {
    return {
        nodeName: process.env.NODE_NAME,
    };
}