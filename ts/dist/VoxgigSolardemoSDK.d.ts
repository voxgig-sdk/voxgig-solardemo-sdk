import { MoonEntity } from './entity/MoonEntity';
import { PlanetEntity } from './entity/PlanetEntity';
export type * from './VoxgigSolardemoTypes';
import { inspect } from 'node:util';
import type { Context, Feature } from './types';
import { config } from './Config';
import { VoxgigSolardemoEntityBase } from './VoxgigSolardemoEntityBase';
import { Utility } from './utility/Utility';
import { BinarySource, binary } from './utility/BinaryUtility';
import type { BinarySources } from './utility/BinaryUtility';
import { BaseFeature } from './feature/base/BaseFeature';
import * as sekreto from './feature/secrets/sekreto';
declare const stdutil: Utility;
type DirectResult = {
    ok: false;
    err: any;
    status?: undefined;
    headers?: undefined;
    data?: undefined;
    text?: undefined;
} | {
    ok: boolean;
    status: number;
    headers: any;
    data: any;
    text?: string;
    err?: any;
};
declare class VoxgigSolardemoSDK {
    _mode: string;
    _options: any;
    _utility: Utility;
    _features: Feature[];
    _rootctx: Context;
    _secrets?: any;
    binary: BinarySources;
    constructor(options?: any);
    options(): any;
    utility(): any;
    secrets(): any;
    prepare(fetchargs?: any): Promise<any>;
    direct(fetchargs?: any): Promise<DirectResult>;
    _rawRequest(fetchargs?: any): Promise<DirectResult>;
    graphql(query: string, variables?: any, ctrl?: any): Promise<any>;
    Moon(entopts?: Record<string, any>): MoonEntity;
    Planet(entopts?: Record<string, any>): PlanetEntity;
    static test(testoptsarg?: any, sdkoptsarg?: any): VoxgigSolardemoSDK;
    tester(testopts?: any, sdkopts?: any): VoxgigSolardemoSDK;
    toJSON(): {
        name: string;
    };
    toString(): string;
    [inspect.custom](): string;
}
declare const SDK: typeof VoxgigSolardemoSDK;
export { stdutil, config, sekreto, BaseFeature, BinarySource, VoxgigSolardemoEntityBase, VoxgigSolardemoSDK, binary, SDK, };
export type { DirectResult };
