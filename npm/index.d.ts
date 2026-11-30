declare module '@apiverve/riddles' {
  export interface riddlesOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface riddlesResponse {
    status: string;
    error: string | null;
    data: RiddlesData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface RiddlesData {
      matching: number | null;
      count:    number | null;
      riddles:  Riddle[];
  }
  
  interface Riddle {
      id:          null | string;
      riddle:      null | string;
      answer:      null | string;
      explanation: null | string;
      category:    null | string;
      difficulty:  null | string;
      source:      Source;
  }
  
  interface Source {
      title:  null | string;
      author: null | string;
      year:   number | null;
  }

  export default class riddlesWrapper {
    constructor(options: riddlesOptions);

    execute(callback: (error: any, data: riddlesResponse | null) => void): Promise<riddlesResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: riddlesResponse | null) => void): Promise<riddlesResponse>;
    execute(query?: Record<string, any>): Promise<riddlesResponse>;
  }
}
