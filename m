Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251947;
	b=AvIXJEJ1Xl4Kp7Yu1sXErHtoxpu/k5wg/acZ7oafVrAzM98+HtYcd7ZgeeHV51OK0/xf
	 B4aVabR2MJc0hoZQNiGloEyml/+H7ChMmVfmLQ9nD38Bx2zWBFK95L17ygVwL2SOq7X5m
	 DXEt6MJRIGbJLqPu7zza2CAqOPVVKVz+zXtLfwIuxOuVF2LE8CWYl8KBZN6mbdGOpaUCx
	 G7JXZA5PDbx9pmWM1+VggNAie4+U7Y1IYlzKcJsB8UTVxFTkbUuW39uOV/eN2YNZ0Pw/a
	 FADZGvo5xyUjwkI1NhS4ef5q7nROaKMcgjCa9sjOmVoAOQwS5xF25B18UtQyJ8CbXzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251947;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
	b=EPhi5UKJ0zP0hlw2r/mleeAgr2DwjKF1kVrD4HbXX4khIRwDXTc9Z57k2855BUAqhUz5
	 R7T9WqR27/v5SPxvqgm3MfX3unFb/4j36gWNU06Jkz/m5ldmnCCd0Eva8bv30Mp7taCel
	 QZKlVCgLh42GHJQVggortstME2uK3Bl6ivfpLS5BKsE4WecCWHR5w8vnD4/t0108y40hE
	 MlJN8Y5eKEb7WOjDYYy/M3wq15NXt82SaHygSTDmYL6mQB/WUBW8DFQM2GyAVZc5Edaxv
	 YnfEIDmowKKDOyc7WVs4BsPDZxPF65WVdzaiTU2WjCR3PLTJOuJVteUo6EbtfOh4SMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPji4AnO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoKr2GDM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B9B606A32F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B9B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPji4AnO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoKr2GDM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHqFl2785441
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:39:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=; b=oPji4AnO147mkVfm
	z2WqrZPCaGeKkvlcx21ZjX5rKBu0DVra/ieMtupKQc7eZqFv+hVe73Fy6S78s685
	zohwVjqOviRL+X52FNkYjccuIkpsgH3O2lzAlX4oJ2bpiPo5ZzlvPiGPuE0nt1GD
	Qa9qXapZjnI6aM0r9yw6eKvgRCD6DxQeQKO0HrJrm8IW+dMdJihJfTBKfeaZdkWI
	q/SUvkSkDojm3B51ko328A8R4ySD1zP1wpLeGH3ptWJFjknzOdxqr7mzUBH0kIVz
	6EVF8TcIAQs63EfxM7ugWfPhOn7VuSZgHblpn4QhiKKKRFDXLhp/HIQPPG4suwK0
	8FezfQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gshcw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:39:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-530cd3dff25so4887961cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251945; x=1797856745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
        b=MoKr2GDMumfBiMPoPMfBqKQfnaDQfF/nJaFjsQxdKfq+JOFE+uuOkmuxmhpDGdgBaz
         sM619LHwUCvshd1dMU2w2jmK/dQIVPRLQNDBq+QWp3DMDE+N/jzS28bd/4jeTqZA30Nw
         SX9zFN7PNwjL8Yo3W8wAAzvCw/H5UFnS8lu1dilKl3+Mj925O6vpo4TA9jF3M4DzdXen
         3jVuDCFQmw4bVrWMzb6LH4uQU/HcxIzXLhHjcSx6FSuqTGvLsTSHKdVkBbkjAE8FM1MD
         FJsEtmg9c1IicRNAxyz54fqRT5NV1AtaijT61ACWriOAqHzorZ/KIO6cGBhXxyAQ+8A7
         CFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251945; x=1797856745;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
        b=VpS31MOL0nV1eyFf9AIgk4i084JP8b7GdOQY5JiEZn0mpA/7Kt1Wff/iHwR4YG0JyC
         bb+GGiH5od/OBVqvlOHxDC5ta08UuodNGEvV/Jnt4FGBIkp0GhgrKL7dnx3NY0s4WhKc
         QHFKRsRQRAcPMZ59SIbT41kMFAlpnthwI4oF7OkNJkBe+hhVuTIZY4V7KjvBzkGypJOE
         q5F67a8YCTqUhSEQldktPNi7HdWfs7xthOeDsD3IrNkBBBES3jHjngzh0LPvkJ9evrHE
         6vIWt2AvKAZdvoXh9ENUKerQIZNNtQPkaR69OOLvnSgV/j4+S11y9cossyq/QXnDutYY
         ralA==
X-Forwarded-Encrypted: i=1; AL+hErHt+pLpkQ7Q/KCn2pgIiqUZH9WZeC4LrK9mpbDinm38NYHKXWlAkvoGcXznmJbmQeVakRAes6vF1UC+@vger.kernel.org
X-Gm-Message-State: APuU4Z9ealn67BI1PEfnIo/aQXrSybgq8QaDbzJ0cuTejYEFw0E/FYSJ
	hL5x5RqAbSFM54FRsVCd8L6hiQhaVBngjvHPLnMkgQcA2gEhAukMPT0f1u3kmcuV1I5WL6iw4oj
	xnmav4Y7NlgVeGqpMxbJZ5ipb+a41Y8Cl5bVz4AesnURDTTgqBEefuMafI6sKMhQt
X-Gm-Gg: AZFdTZe5aMTMIA62Ah7CeXYaoM5wQCEoN/VARx6M/Zm0iR1zZ/qocvp9dnmZMXdqzD3
	LKG1Fmf+LfSanhYsa6pn60cl5BzjZzCorQ0s0yIKdC5I0Xr1Zu0bLDRYqrgc/sjKapSJvU/oeYx
	XYE24hM0kX+yAh0l9xwwSCbMb2VFtvzYrsXJscXaMUBUuaZE0Yf1DOqYOib9XKcNJ7/aWl0K7zO
	kEPpO1v+J4NJG0mQwGyu3izZfInV1xTzJhmLRW0ZIEDfBuD+NkkpfPmMoHbUwhyXm0xdf4ADuyt
	VzId7wZgotSoFr8DdKK4K5KrMw/43UjlOFUGFe8OfroCpue4TmFTPI03f7/MKIyXdBDopqIfqBS
	DNzCksHySt6fjZInIyJdaKX8COzxFCQ/6dVYbo4W3oJ1rQSxGlno4+elJbiql5Flco8qugIc=
X-Received: by 2002:a05:622a:8441:10b0:55e:af8b:e726 with SMTP id d75a77b69052e-55eaf8be976mr110004371cf.5.1797251945217;
        Mon, 14 Dec 2026 04:39:05 -0800 (PST)
X-Received: by 2002:a05:622a:8441:10b0:55e:af8b:e726 with SMTP id d75a77b69052e-55eaf8be976mr110003541cf.5.1797251944415;
        Mon, 14 Dec 2026 04:39:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0ff7sm1290522e87.52.2026.12.14.04.39.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:39:02 -0800 (PST)
Message-ID: <03b7a75b-1cbf-40e8-b382-027f892121b4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:38:59 +0100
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
Subject: Re: [PATCH v3 4/5] arm64: dts: qcom: maili: add iris video codec node
To: Wangao Wang <wangao.wang@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXxq90GVnqVw16
 W6Otc83ttHkPx4iTzMa2o5xJrcqhfEjVGf1TcXshcO8SYKDvbmK8JnMmovJo3bsmdtOyCv6ND7I
 YOZRYRMhkEyTDG0+CQKO0UCnnqXSHFxZJMLQBmHt4atqzlZZhCgb2w/oG1kHZA+HddAW0dTBafl
 ckWtG/yOcUBye6VEkkmMpNRp15/uW+lO9z4JFjgvQCAnukzlFP72GdtK520dJtzNu0R3Ebwl3D3
 npC4tZKLZTSdg1wGnGJ6MrkcyzOMRI5x8FfFu3AULU56Yfr3QTSbB8Gx5ziKRslR/fuktqOBw5C
 iwozvxgwRqeRmiKqeYiMWwm+4SdSJLru0nkeeQZLCABEeWZW28I3sKAeUmqBd9UlwFcvJvcrj+W
 HEMUj790UUsqdtCMQYo53a6RUn3exeSG5kBokxm8XcHJAOBvEpIf8pNiXOhmbTmUhlHsU168Q3N
 764t6wL8ZCa2gGAONnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4FMjhzeljMLL
 e2xEv9NuvwqpHZcBl+4ddsSJtGz6jLZueRJdUTj8Hohjbo8wu7rLIoDOax6uf5OjX2SqjVE27i7
 N46YiJQlUfn+3sWwaUcE3jV4xz+Csjs=
X-Proofpoint-ORIG-GUID: u5pDuweNUPpmLlZM5DSrnTUdHGyAlvYT
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fe36a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=v_uuIaN51K7Rpv-7mJcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: u5pDuweNUPpmLlZM5DSrnTUdHGyAlvYT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 11/19/26 6:13 AM, Wangao Wang wrote:
> Add the iris video codec device node for the maili SoC, describing the
> register space, interrupt, five power domains, eight clocks, two
> interconnect paths for CPU config and video memory bandwidth, IOMMU
> Mappings, and the operating point table covering 240 MHz to 1000 MHz.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
> ---

Please resubmit this once the iommu/subnode blockers are out of
the way

Konrad
