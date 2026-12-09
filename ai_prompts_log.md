Prompts/Copilot Chat History Used for Coding

Link to Entire Chat: 

https://copilot.cloud.microsoft/chat/share/eyJzaGFyZUlkIjoiZDU4NTdjNmEtMGY2OC00NGU0LThhZTktMTdkNzAxZWIyZTY3IiwiY29udmVyc2F0aW9uSWQiOiJlNDFlN2NmYy01YTdjLTRiOGYtOWExOS1lOWQ3NTMwMzU3N2QifQ%3D%3D 

Annotations on AI use:

- As noted in the specifications of the project, all Code that was implemented from AI was checked and fully understood prior to running and including in the pipeline. Context was given to Copilot and my methods were explained. I explicitly explained in the first prompt that each step I outlined, I wanted one chunk at a time so I could read over an implement successfuly.
- For creation of the metadata table: I understood that the proposed prompt would not work in a pipeline, so I prompted Copilot to create code that would be reproducible. I didn't understand the code at first, but after reading over it prior to running, I realized that it would make any sample with HC in the name the control and any other sample the treatment. This was more reproducible than the proposed method, which wanted to directly use the names of the samples to make metadata for DESeq2.
- For modification of decimal counts to integers: I noticed while creating the DESeq2 object that the assay has decimals in it. I prompted AI to help me change that prior to continuing.
- For the DESeq2 methods I went through and ran each and compared with classwork on DESeq2.
- For understanding variance stabilizing transformation I read https://www.rdocumentation.org/packages/DESeq2/versions/1.12.3/topics/varianceStabilizingTransformation . I learned that VST is a function that is used to transform the count data to be normalized by division of the size factors and normalization factors.

