import streamlit as st
import joblib
import pandas as pd
model=joblib.load('Risk_model.ipynb')
st.title('Patient Risk Prediction')
age=st.number_input('Age',min_value=0)
length_of_stay=st.number_input('Length of Stay (days)',min_value=0)
treatment_cost=st.number_input('Treatment Cost',min_value=0.0)
abnormalLabCount=st.number_input('Abnormal Lab Count',min_value=0)
if st.button('Predict'):
    input_data=pd.DataFrame({   'Age':[age],
        'Length_of_stay':[length_of_stay],
        'TreatmentCost':[treatment_cost],
        'AbnormalLabCount':[abnormalLabCount]
    })
    prediction=model.predict(input_data)[0]
    probability=model.predict_proba(input_data)[0][1]
    st.write(f'Predicted Risk: {"High Risk" if prediction==1 else "Low Risk"}')
    st.write(f'Probability of High Risk: {probability:.2f}')