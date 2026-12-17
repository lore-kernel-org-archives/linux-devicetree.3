Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500955;
	b=eGTjJ/kcqR5wZruT5ZL5H59lUTADL7vjL7owr5pylXUAyEy4UQacXDBAhmPiIoK8o0TU
	 5JjyOheMxlAsqCqw8CYwxzi54yOkmsJL9DQskQ57kI0pWXSDH7tV8HaJivkj8oH2W+BHA
	 GMNWfYyxqF7RbcAmlM8mhAdnyEFpMV7zHLPP5gmZYVeuTsDlXPvHY548BjrbN2sAJmecW
	 pYUXQzyPbNJaaHuBhir3jeNmaACkfoYeftB7MtV1xyVgV+cPiMdHmVbotELguEsW0eCUa
	 rwfmf59BRKTwLyyyXytZiyon4Nsv+oOmD4g3Ck38GxJN78VLMY9mZXSV5b4oZboLwog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=;
	b=j+976Wso+c/z2uT7uK4gIiuVgmfWSUJSHbZalFC+nHxkxyETIGydXKO8NJd2xUPM+6vg
	 zCUHadyEA0U7WxSWBjKEbQ0CPWFbmvneH4FV09EPPRthMNuvz3yeRS5RmdJe6W1rp5gnk
	 O183axdP1Dj90I0IUzn7+lkcllWXn4qCWAPHpt4+nkfLLsr7hmRSiBdEZiwSV3SNlq5L1
	 lFI7eOA2d8MFzxP9eGhRYvjqgJyRXipgn2XZO6PytTb+qEvpJTZl3y/CuRxhgAVMXCzGb
	 wWeSLCitL3h+pLz/D4z6n2yguE6aym+F2R2Cwyy2pzhlvbbOI0NwXl/BTlVPgoqVNRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHtqLAcu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VZjD0TsU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A3A606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHtqLAcu;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VZjD0TsU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iSfM3859877
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:49:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=; b=dHtqLAcuCA/JUqiH
	xQQr1pEGJ8O0t0XbfpUcdhU3ZaWdR54zHbh9mOuMhRTEQlqsGwGUxzKyNVbk0QGI
	6ybNgCTfmmlviIdef8AuVCqiDDFbPxnYXatmcw1jnN5IA7P7vp89cKNZ83Lhgyyt
	tbAWLqNCpxwOO7gr1kIxM5kJLcTyQjXRYODwa3k/YCqRET78oQqCS9sm2R1WY4oZ
	uCEcqqsC/L+O5ry+UArrWMQvqIqG9XxLcqKU4lF7lsMod+qZOGO/ASobULVj9PLV
	bEQgZ9DR9BLMOPABOmOMv5CCHYnpepQiFzWMejPeBPqC+Bp/kfdpZNyc5ovaAKoj
	JSZc5Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce80qa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:49:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94ca150e6f0so17450185a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500953; x=1798105753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=;
        b=VZjD0TsUMf6SouzeyVe6o87Xnvw1pV4uoUFNWHDOOcdTp1HTYc47DU7FXUQ7yE/SSp
         rKFg+/C32dDumRLHYRi7yeqTq+9YhRric8V901H6cDojNTquTo3ShViUWmRarRk8hFZQ
         A+SQMcisaw11eAXnHY9INeAeljWlQRzQllNAuxL5c2G7vVhEHXhZJFTTW1ITDuxkXtaV
         Y00bE60yNBcpA2MQGadnop+nY8dShNujVECZAQoDQHCvcz3K/QjE1WMDEVeNrolDxD/v
         R4cRvil4eUFCDOld1/GotHKzJ9GC7Fy6RxjJO8dGrwyZtKde2cq1NQNsa6rKHdZ5sIig
         Jixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500953; x=1798105753;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=;
        b=ydQnQMsLM9pJ9w0qZCxsuoZLMlLRpkBIyYviUv+nwCw5YfRtvqie35Bvs48VJEum1e
         ms55FLsNjgXRpvibaElSc5ntw8HOhniImKU9QhtrY9Ii1WX0HBQzyHVFjHKJwlehMy2/
         eVL0JPufgCSuKDCJmDPDL9NDFvMlC/8UupXGFtMPG7Kv3d7+cJQjFB6M2pc44LcrAMJM
         jJdciZ6hIjV41IhlLRG3aeGgptlxJfUip1i+JanGlgKwz8NweOJdCofu8XKWsTSpmPmc
         WosstzfT3KVCfdstpAM2Jbpl/VQ7WkTY5MEaMoXhWsYljn8KYtqbJPnfRHy+T4l86ncx
         EfIg==
X-Forwarded-Encrypted: i=1; AL+hErF+dITx+s8I3VHSSXj0CNRocbhwXuH5D/PZWDPFdomO5n34z4P2s3DZzx5vQd78zxD1X8Ngu8fc7gEF@vger.kernel.org
X-Gm-Message-State: AB4q+uGzm5mSQOKnFipzFAjUUxUotuiSeUylH2Wise8CLaEndPOcIXRz
	vfO0JKHHwUE1C5mRTSLVoFDmOFA4O42uYZ3HKo7SXbj5PoTZljj9N/k7hOQJC0zXjGM0j/m8WTh
	mCORJ05L1tQY9DQ29mQ8vKg2wNazX8Hm/ZgRzQijDqc2xQXv7Uys80zJrIAKi+D4V
X-Gm-Gg: AZFdTZfL75YTUhjlFIZweMG3NZoysoe6fZGDKuxCE2z3/uvTOwbW0DjxSL3gAuapFK2
	sR56zst7bdDv3luEjTmS0xCMVS/bExsToUxET6lBSxONXThzBV2jQGm6Fd2u2iJtUqgVHbdClpj
	ggzlKs3xsCxU3qAFgdjF7gVoSN7PhyhQGHaCNd5fJ6s9Kha4MPY0x7+pcWMEi8tOWqGkrAQ6/M6
	o6+prUC7sxL+J9IZbdq8eHehC7Lsoc6GnhY9F8JdFdZia2TeWDKnXhQVwy5tEzKTtPKYwFt0S/K
	wx8/G167JWHDzEIz6+7Lwj1mSwUnyouMMPGLV/6EBVpqCgnNmcdKcvsVGZS+yvNyvjV0+vdv2X6
	IAOZ6rTBEtWf3f+pW7hfybsnRPqISWZ5m82s4YTpu3YUzrBNhYtiBm05c+eaGCvjuCLHrJol95v
	gZwfhiGQ==
X-Received: by 2002:a05:620a:6305:20b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94f13943aa5mr179455685a.6.1797500953156;
        Thu, 17 Dec 2026 01:49:13 -0800 (PST)
X-Received: by 2002:a05:620a:6305:20b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94f13943aa5mr179453885a.6.1797500952748;
        Thu, 17 Dec 2026 01:49:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm2632952a12.30.2026.12.17.01.49.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:49:11 -0800 (PST)
Message-ID: <5b6c83fe-0f45-4cf0-90fd-b21e91116fd2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:49:09 +0100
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
Subject: Re: [PATCH v3 4/6] arm64: dts: qcom: glymur-crd: Add PM8010 camera
 PMIC
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-4-29cfeb218683@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-4-29cfeb218683@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b019 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=42T56PQHsZoP4MzVX0cA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 9pudO-3rrhulCD7-Hpy7FX-pOJ1r0GvY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX4mZEUb7LZ8KQ
 Jql+kzlRC3g95GiS5rleoE7ZOoBcMfWkDmsn+OTeY/2/d5/nmPfhfOcKH3hU4lZBfuNw4+JIRaA
 6XfWzv4cbTr6EzkvE6H5WyW+uy+zZIQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXwBOQDbB3eay8
 fRpNcdy9i+rYEVUzov+segjY3w3PY8SovEgJcZOSc6d90tSvmYpyyG3qz41D0tIh2VPFQeUboX8
 piozLXXjjqIsjAgR0Oyh/fJNdG8F11TEgBOOvFDtmevWqevSVfFCUMrebNnpm+hBtuwXZcPcjiP
 XMS0xxALqxEV8R+Prq2jpRYqVZnES30XBCVURiwdnNwrQ105jkfQC/mIf/suOU9ltb1JJLuwYid
 VDw/NrlyTQQLvPZifHvutoN+bTTEtPNK3dR5KGr7Vyyyj9sQZ5ohoJbwhdFzjzylBmlSby3QF8H
 kEuUQpgn6VWb+nC73lUo1i8ofxWsauZcsNeJVEDKU8SXNwZTwnWmoQYiu3gBvHe/bLfDJrS7iqh
 +vGgd8g+d0L3iiOg+uG+leAHBsVF6mbXL7CLETWNoxsUOSjqOqNXK90lXyHNPz5Yf6sp8r/6bw9
 txUt32e9ywgpZOzECng==
X-Proofpoint-GUID: 9pudO-3rrhulCD7-Hpy7FX-pOJ1r0GvY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170038

On 12/8/26 10:03 AM, Nihal Kumar Gupta wrote:
> From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> 
> Add the PM8010 PMIC node with seven LDO regulators and pinctrl
> configuration for reset pin. The LDOs are needed to power the
> camera sensors and associated hardware.
> 
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

[...]


> +	pm8010_default: pm8010-default-state {
> +		reset-n-pins {

Drop this inner level, put the properties directly below
pm8010-default-state

Konrad
