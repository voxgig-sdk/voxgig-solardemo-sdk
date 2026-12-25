export interface Moon {
    diameter: number;
    id: string;
    kind: string;
    name: string;
    planet_id: string;
}
export interface MoonMatch {
    diameter?: number;
    id?: string;
    kind?: string;
    name?: string;
    planet_id?: string;
}
export interface MoonLoadMatch {
    id: string;
    planet_id: string;
}
export interface MoonListMatch {
    planet_id: string;
}
export interface MoonCreateData {
    planet_id: string;
    diameter: number;
    id: string;
    kind: string;
    name: string;
}
export interface MoonUpdateData {
    id: string;
    planet_id: string;
    diameter?: number;
    kind?: string;
    name?: string;
}
export interface MoonRemoveMatch {
    id: string;
    planet_id: string;
}
export interface Planet {
    diameter: number;
    forbidReason?: string;
    forbidState?: string;
    id: string;
    kind: string;
    name: string;
    terraformState?: string;
}
export interface PlanetMatch {
    diameter?: number;
    forbidReason?: string;
    forbidState?: string;
    id?: string;
    kind?: string;
    name?: string;
    terraformState?: string;
}
export interface PlanetLoadMatch {
    id: string;
}
export interface PlanetListMatch {
    diameter?: number;
    forbidReason?: string;
    forbidState?: string;
    id?: string;
    kind?: string;
    name?: string;
    terraformState?: string;
}
export interface PlanetCreateData {
    diameter: number;
    id: string;
    kind: string;
    name: string;
    $action?: string;
    [action: string]: any;
}
export type PlanetCreateAction = {
    $action: 'forbid';
    id: string;
    forbid?: any;
    why?: any;
    [key: string]: any;
} | {
    $action: 'terraform';
    id: string;
    start?: any;
    stop?: any;
    [key: string]: any;
};
export interface PlanetUpdateData {
    id: string;
    diameter?: number;
    kind?: string;
    name?: string;
}
export interface PlanetRemoveMatch {
    id: string;
}
