import { Injectable } from '@angular/core';

@Injectable({
  providedIn: 'root',
})
export class ConfigurationService {
  constructor() {}

  public footerConfig() {
    return {
      author: 'Iuliana Burdea',
      group: 'JavaRemoteRo78',
      projectTitle: 'Lumea Jucăriilor',
    };
  }
}
