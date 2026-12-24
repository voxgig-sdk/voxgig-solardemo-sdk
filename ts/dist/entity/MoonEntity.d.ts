import { VoxgigSolardemoEntityBase } from '../VoxgigSolardemoEntityBase';
import type { VoxgigSolardemoSDK } from '../VoxgigSolardemoSDK';
import type { Control } from '../types';
import type { Moon, MoonMatch, MoonLoadMatch, MoonListMatch, MoonCreateData, MoonUpdateData, MoonRemoveMatch } from '../VoxgigSolardemoTypes';
declare class MoonEntity extends VoxgigSolardemoEntityBase<Moon, MoonMatch> {
    constructor(client: VoxgigSolardemoSDK, entopts: any);
    make(this: MoonEntity): MoonEntity;
    load(this: any, reqmatch?: MoonLoadMatch, ctrl?: Control): Promise<MoonEntity>;
    list(this: any, reqmatch?: MoonListMatch, ctrl?: Control): Promise<MoonEntity[]>;
    create(this: any, reqdata?: MoonCreateData, ctrl?: Control): Promise<MoonEntity>;
    update(this: any, reqdata?: MoonUpdateData, ctrl?: Control): Promise<MoonEntity>;
    remove(this: any, reqmatch?: MoonRemoveMatch, ctrl?: Control): Promise<MoonEntity>;
}
export { MoonEntity };
