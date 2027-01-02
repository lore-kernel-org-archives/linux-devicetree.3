Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872785;
	b=wEenOf/C/5Ko/ATM9N5NVXV5fTRiQRMS/ZVm5VYkaXYTIR6OX0aOAV96t4g4ZNa1Vs5J
	 YzCZ7CqWml8SIjUtj/1qy5RObEh1L1VhVMv+GDyWssg8Sj13Pxa9LcpSo6gqMTcmTy9Qk
	 0j/jRlN1YJ7kIl67kuJIVjfA+vUr536xPFm3iVTw4nUNMLOmj33WTHvD4VRkj4E0uzw7Z
	 hp6FemT67d5DYWAL9I24SO08ph9/TZENOdRQrYF5Mms016l5A+VAaucrFcQg/ypzhAtxu
	 6wQO9DKYZ9+E+42z9wY0NdphDLZbCBT30/0cPgZpO4ga66BS4X0A+ynzmaT9mlezQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
	b=H2NGNi+1jem8uOpvENxa+WdnudggQoMlY0Jv+JDVA6/3EMNtbCG82B8+fgRX1N3KZdnT
	 7SoNXZhXxfrR+5hbNwlYU7r0RXKjAkWwe3R7ZOwKSDUn1jkcyfW6tCeDj9weOrwplp9KQ
	 /VHpYM2nEfT4WkUHP8WEzC4w77CjX1gtReFNnNNI/qUooLcQF4/4AwwIYaltKTYgZ6k5W
	 lVW9rBwQRNwbdZJtfQiivU+nyk7dHrDJ1QOgCCDtMEDa28eZdySuiBwmxq/ztGit1VNEh
	 ppX0ldTVdt2qvD6jkZf0jAT3dhHV46Fw/0vrR3m3xk+0M1/bmtAJSCRLRKiH4EqkR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCQMqvRX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGHUB9Z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E703606A683
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 06:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E703606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCQMqvRX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGHUB9Z
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kGis3228342
	for <devicetree@vger.kernel.org>; Sat, 2 Jan 2027 06:53:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=; b=jCQMqvRXMcEG201Y
	z9sGHElUyjj7xHwImgA3//O7/dMZTYZDFBHkI5TojC9bpObfgXYVG9zsZzQ8HAAf
	x8U+GhZsKvex1fauJnlqimg3sUlT4+1qkY9SYyRt7av93RN/7mG1vahTzw0PdVww
	6j8FsuLkF9FKOWEHmy4Wy/cEup9N87jUGPTrKBLXiOVS9oeRau4sIH8FOAjuUV5Q
	GFX4NzIpgPOjhR+5EL3fM6wAsvtd6DPMnNUrrLSMry0jzLe9fvAOvrqfA9P8FOIb
	rQy7tW11FmJ4rpYU258pb6PtmUpqsGQqGNGGH5ldCxonlSvLpqASZfdekickHrnt
	uEouzA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxtdhr5mr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:53:04 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38d06971444so9462346eec.0
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 22:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798872784; x=1799477584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
        b=ajGHUB9ZJsqij/gevZhnTEbA+uBTpoTA4hmgVKjTuhMft1SSWq2Gf0ihFcGR8zwOlC
         AAAuae6CpT8O2cDbdJ8kIkhDGA+J7drExsytQW9yDTGfFJOgGtm1kMIzgqKkWDioz6FK
         jw6Y40H0Sadc//BGLHvSdWhM6odblhEmHAek/1gKoYPM4m+WVeppYTw+gHYZk8Nqk5t5
         UcTy/qp1LQz+tPxf59YAPX4lSct98DHxQMikrPNtc+abuOwqwdRfeiUuIOEaNPeigx51
         xNKUC2XP6xFo0PtOxi3kHj44CUrZCMywmOW0Z67kmcjc+JMaq51wF1oQsKjK8y9lSoIb
         tUYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798872784; x=1799477584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
        b=2k4AHl1l0jQy8W/i/7BJdSBkq5Fg9TjdzhXknbxhx2S+BommNXluRQUTCLUhxw+fTa
         sxZqXeZY0wI+x/btYDNFqa/pRFlyACMK9LiKijQjYvztFcfci1SCi0Bek5ELFBGetQ5Y
         fSpjOUnsrImGl7w8lCWJj7u8v/AAQVbVhXuQbViOP0kT6E7lG86WPUWkFXENndeSeMGQ
         L2tUZWIy+xbSKpZPPXT1ghukhpFL6PR3O34dr7idWNrcex3AKUHE0U68LI+ELcIFOH/R
         mv+zl1p+PTwh4mPsQzk5HzMscwJWzPj6nYcGcfVB//G9KvcJCtURFJ4JwDAlZ79tKsCl
         KDRw==
X-Forwarded-Encrypted: i=1; AL+hErEP1Mcgtp5Rqi7+5li+SnUGXgPafSmFah7oKdTitmW79GNdTOEZzLkDNGFNqLv7aYJ/NtsazRRfeUo8@vger.kernel.org
X-Gm-Message-State: AB4q+uGS6QTP0TQ9xLHcnzKypXCybGjoBVVdy1W33LE2WBndeVCsS0Nn
	WhPiWAJeqvuLfDHsgfR+VG/HHXRbKPCV1Cl7OT5mmSWJHTd/LsKOgFSfo8sUhbGHOLw54NbMwFZ
	6V1DM+40TqgOasly0DGR+/4Z7OyAw/CkQ1Ag+L7itSi/XCKEUvZ+hFeXIcDC6ugI=
X-Gm-Gg: AZFdTZccsyCSPtzMvo2JWh4h7Ce1GUK70z3F1AQbfzWnh1tkZtnFNIWknX1LQyPWeZU
	0MOEWRKIO6dBv0umxzojpOcHWSsINjvyng5LeCESesZmjatywz8X0xoAOD63DM8MNdbBWQwtOEF
	/jfiPnR7GN7QWAIQtWZPmuf1TgQt/WuolFN/YsUptBFIqu2UEUcg9yehLxRprHkUwFXWy8V8yo2
	5Aq1t+86jEu+PV5SNnCFLNN/BoZDN52SLPMxAUlbGJ+yhMrCz851zrBC57Yo6zH0SD0je/7rCyH
	IR9JPeip1VD2axlYiCjcURHlnXP4dK7MsuBZP2BRT9AzlsGr6WI4P0DOEMIjM/zRYncW0S1PLij
	3cMzwSuOh723ii/rERtB0cE5GD8rCAR1CZV3FyA43OPVZBzYwDCgVBXA/Z3920rSMH7qSyeeKEP
	Vpbw5iHUdY6cbYCH9c
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr45403145eec.24.1798872783578;
        Fri, 01 Jan 2027 22:53:03 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr45403114eec.24.1798872783006;
        Fri, 01 Jan 2027 22:53:03 -0800 (PST)
Received: from [10.43.110.76] ([152.56.8.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm14497235eec.24.2027.01.01.22.52.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 22:53:02 -0800 (PST)
Message-ID: <ca1b0b9c-39b1-471a-ac73-8d83ca281dc3@oss.qualcomm.com>
Date: Sat, 2 Jan 2027 12:23:09 +0530
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
 <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Language: en-US
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
In-Reply-To: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyNyBTYWx0ZWRfX/1GwgIF8N/eb
 3awdUG4cWw0ee4OqWQ7Iq7hwhD9LlGfcfw6/w9nga21neX68HM7Lw6HxnckByxUZnSiIC6ILMPk
 XWL9hwYuBiw6lmMZCtYRhQ2tmkBjYHc=
X-Proofpoint-GUID: pys8zT8UlM-suVrKLNmx0GLbTqxQkYhW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyNyBTYWx0ZWRfX0QgH1nTDOi0I
 /cgsf6zSNZ7yonWsWQKfXN799Y+7HAAiUHJwXfHHO3WkJI4XpQFnF9j0EcowIoQOHD+/KpVyoBy
 BSqsXR1FAqSuv3WAODd5ActqcmK4ORIJQJJrk6bmYpgUM9/t2g5H8uJ8wnCL1rqn44zVDtZWgdB
 FX2VjKE74ydWSjOfldvjZIIp1zhkdW4VVQzm1b27K54LIeTZJgHvSIpvsePuXq4g8nsFV5lGeFl
 j6HX2XPxTFxtkmVIaFgsloI2Bux026l4PFpuHocymJPtWM7NBOf27uP9RrlLvZHXxJE0UP8/fNF
 nFjVcyEx1CyFBsJxFNODfceL2x7jLG3Lci7rLPBU7Pc1TfFk3rPBEDu2ZvlUpgBZ5jJAb0Tr7x8
 E0Qj4t2b0noU71iUPkrNYrM9XkVsp0tV1D6axKTpDTAKQsa7KJrTAGP0+VUe3DmYcddHNUVEKiX
 kEyGh6BOi4khJkSREJw==
X-Proofpoint-ORIG-GUID: pys8zT8UlM-suVrKLNmx0GLbTqxQkYhW
X-Authority-Analysis: v=2.4 cv=UaTE26SN c=1 sm=1 tr=0 ts=6b389ed0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=psM2usBM91ZymK12HFX84g==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=jYvjVvsVEHYKiAl2ZLMA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020027


Hi Konrad,
On 03-12-2026 05:57 pm, Konrad Dybcio wrote:
> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>> The Monaco Draco EVK pairs the Monaco Draco AC SoM with the Draco
>> carrier board. Add its device tree, describing the board-specific
>> peripherals layered on top of the SoM:
> 
> [...]
> 
>> +	sound {
>> +		compatible = "qcom,qcs8300-draco-sndcard";
>> +		model = "MONACO_DRACO_EVK";
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>> +			    <&mi2s2_sck>, <&mi2s2_ws>;
> 
> property-n
> property-names
> 
> in this order, file-wide, please
> 
> [...]
> 
>> +	expander3: gpio@23 {
>> +		compatible = "kinetic,kts1622", "ti,tcal6416";
>> +		reg = <0x23>;
>> +		#gpio-cells = <2>;
>> +		gpio-controller;
>> +
>> +		keye-pwr-en1-hog {
>> +			gpio-hog;
>> +			gpios = <9 GPIO_ACTIVE_HIGH>;
>> +			output-high;
>> +			line-name = "keye_pwr_en1";
>> +		};
> 
> What is happening here?? Why do we need the hogs?

Thanks for pointing this out.
I'll drop it in the next revision.

Thanks,
Faruque Ansari

> 
> [...]
> 
>> +&soc {
>> +	lpass_va_macro: codec@33F0000 {
>> +		compatible = "qcom,sc7280-lpass-va-macro";
>> +		reg = <0 0x33F0000 0 0x1000>;
> 
> I am not reviewing this further.
> 
> Konrad

