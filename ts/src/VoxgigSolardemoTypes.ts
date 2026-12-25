// Typed models for the VoxgigSolardemo SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
// @voxgig/apidef VALID_CANON). Do not edit by hand.

export interface Moon {
  diameter: number
  id: string
  kind: string
  name: string
  planet_id: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface MoonMatch {
  diameter?: number
  id?: string
  kind?: string
  name?: string
  planet_id?: string
}

export interface MoonLoadMatch {
  id: string
  planet_id: string
}

export interface MoonListMatch {
  planet_id: string
}

export interface MoonCreateData {
  planet_id: string
  diameter: number
  id: string
  kind: string
  name: string
}

export interface MoonUpdateData {
  id: string
  planet_id: string
  diameter?: number
  kind?: string
  name?: string
}

export interface MoonRemoveMatch {
  id: string
  planet_id: string
}

export interface Planet {
  diameter: number
  forbidReason?: string
  forbidState?: string
  id: string
  kind: string
  name: string
  terraformState?: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface PlanetMatch {
  diameter?: number
  forbidReason?: string
  forbidState?: string
  id?: string
  kind?: string
  name?: string
  terraformState?: string
}

export interface PlanetLoadMatch {
  id: string
}

export interface PlanetListMatch {
  diameter?: number
  forbidReason?: string
  forbidState?: string
  id?: string
  kind?: string
  name?: string
  terraformState?: string
}

export interface PlanetCreateData {
  diameter: number
  id: string
  kind: string
  name: string

  // Selects a custom action instead of the plain create:
  //   'forbid' | 'terraform'
  // The remaining keys are that action's own payload.
  // A call may take PlanetCreateAction in place of this.
  $action?: string
  [action: string]: any
}

// What a call that selects an action of create takes: what that action's own
// route requires, and not what the plain create does.
export type PlanetCreateAction =
  | {
    $action: 'forbid'
    id: string
    forbid?: any
    why?: any
    [key: string]: any
  }
  | {
    $action: 'terraform'
    id: string
    start?: any
    stop?: any
    [key: string]: any
  }

export interface PlanetUpdateData {
  id: string
  diameter?: number
  kind?: string
  name?: string
}

export interface PlanetRemoveMatch {
  id: string
}

