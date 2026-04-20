import { LightningElement ,wire} from 'lwc';
import { getRecord } from 'lightning/uiRecordApi';
const fields = ['Contact.Name', 'Contact.Email', 'Contact.Phone'];

export default class ContactViewer extends LightningElement {
  recordId = '003NS00000vKtsLYAS';
  @wire(getRecord, { recordId: '$recordId', fields: fields })
  contactRecord;
}