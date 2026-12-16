Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419103;
	b=3UAj4aLlVxMFkhXksCwvF5RIXp7puFUQGmoDbyWyvge1dtO9rFtG3S2phrUFSp4RM5xZ
	 BA4B8luCXT9Jbg78Gm2lMAEL/ScWXuMNjpXCJYZbevXO7I1yI5/68xlC3PXVPQKePHdB4
	 /SnLniOruOKRi9L8LmwKAONdqp/0SKNq0B8nTTxDhAElN5daUVt/m0iWKoj2QAPjc8H5F
	 6VLBQJ1D6HBf45giqP8wTK2oTZHTDHB5eKyjPXhBjj+VxHwXFsA5Y2gWK2uqGhx9J8k6L
	 fu52aZnA1eHQfGBNHzpQ0tlSTKo7HF7n9A+f9iw092dLHLDxbwnlW0F2a8r2tTt7YRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
	b=HKFWUcRMHx9jXh+dkOv21UjbUfwZYDMooqpCUE37K52SgRjTbwHigJ4MiUMbfvyr7a0I
	 r2nrzUXcib3GuKlOQvZ3QVp8AS2DZqEhkyVh3QnI+8QRcr78j5U0/q66GgOFU7gqHF1MW
	 xEgvDawNom+iI6qE8gwlghf+2O8K7jGvKuFpZT6IIVCtPQLl5LAaO9HCLY+cVM8RfLGpJ
	 pOgGOOArBJDWSHya7r5UVKcqA4C1ECeauxuH0bJqFYlwUCqW7v43F+Pn6NbJ3vcLCD/Fx
	 gdDz4DUkDxX/OCAMgLQK+E5x8N2PfjyMwHEK+VHPehjLGGqaxzD6oo++2jTmVv0Dk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PK5rj4Ie;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNjfGWeI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4939B606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4939B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PK5rj4Ie;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNjfGWeI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B6Z61859937
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=; b=PK5rj4IernxL51pr
	Jw/oVqPg6xJmmaRjCM75bYEug6xdm0Mypn3AwLqNJBbPzwVJ5Iatardeh86mT8bH
	dzU8oKSrlMld3L2PwrFMyppRJiu6nEd5YmVFUX8eier6EDPYvm9uH6rWTB524aWk
	Bvu9TyRcvQSyPI5sgk4+pnDR1vMhNu8qDRxsajQ92Zo+Og0oYmgoi3tgae6KsHvx
	PiJGalWe67IHHQF8woJ+121Now+plcQS9vB7cN4WMbFagkCRWNVEP0dZ+Nzk4rpV
	x1x8jCe28MoU8gz7smfLm4JcMhb7WdXeHwje5TBwtNCsCQoNXG4EDc42IVeTXFZy
	sPtN2A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53e6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:05:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so3126221cf.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419101; x=1798023901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
        b=TNjfGWeILYPPNLd5yNqvWM8t3zsylTf9wKqaKhioGE0rpW7P/26PtM3Yenr7gqTQM9
         2gDAmh3pEI/qoa/qMK7j/urRn0Wu8Dy01hAkQU/WJBVp9sO3+O4m2+7gC4nyEfGKN/8b
         t1BC4ZR1tlGGl3IUQP49m1roQTi+ERpNYfjmRHWjB42Q7BIaT05Br2BZNHbkohCcvtWT
         xIoxtEJ4XygjdSjYQVUJR1bwoxB9T9Ju1oYNxlSXLLup6tXDTyeTCXzbpjbxDOVf7Alt
         TiX+9FGkKbMavw83QRvSt9MyhYN6BW6IcVxUjtCajNlZ2U9tgJ1y51MJ0ET1ftloVFs+
         F2rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419101; x=1798023901;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
        b=rqiybRPeFyqp9W+LYNj3kof+UAVYyQYnFU67U5YS0XiCbWM709rgm+05wzwqXMcZmb
         0ZjxmGntugMGCwmoBv7XPmH3xWry2IWSwIpKEyIs0F0DurF540mMaECdnZcK4+fJfDoW
         /6kxmMUlZIgvW3OgFrqSma53qxzKeugAOzmUjjHlFkb8Cvpds4uNXqW7ejXWVcIqdJQn
         6+EUvU4BuzCyOvUEOg1lJ8nc8dngE7pBEZ3JbBonx3Vsn1wDZrghEcmg5EY24P15KZmh
         q+lhiqF7CtqG1W95QcPftEtss8lOQQoXBF9jlygcc1uKhNWg5rb6yHjZbBM2YmwdIN6z
         xCbw==
X-Forwarded-Encrypted: i=1; AL+hErHAEx4BOqlFmLxPtOkokdsRnZzltTyN8zaU2DvLCKaayEzDHXZ+mgR1eksfarlzjcGV5h2sfgqDbqcr@vger.kernel.org
X-Gm-Message-State: AB4q+uE9HGaFtRiLMmAafMLfDh3rmpsevv/cM0TScs8LzH4PwtVMyFdd
	748qAB5F/raPTa/gk9s99DbYRh+5BJNH204ECDS0JEbphSaTSs6QeXIauq4e9J7Pu9SNL8l5cwm
	DPWrNa6O73c+6kG8cs7hYasWdnCsH5g7ClfwJQ+E/V+wo3H2ych5TgyVt0n2lbIl3
X-Gm-Gg: AZFdTZdXKFRDZ200AWzIWRQs8J9gBmucgSWuZGjXQ3hWZ5Vc7NxJB/XlWnXwv3opzid
	CtbNkTEMMcLwkiA3M7MKEnG/l2M2KMDfEQQhMx8YNFobwNpDXg0NbIjsBBXRfW+u5UKvtFctXEu
	1QeqKAOI715B/B/R4q60ix98Dzo07M5bOy7BAPMrcWoHzkllsdgEGPgnvjoqX0jSvLsrb6ik7+X
	vTN8R9VgPnTX33nKEztd757uuC9gZ9B8d711iFbvaIEDJoYaMUVf6psiBI/W+7tf2COZQEMrAF4
	IA0xiRGLlvIT9D7n2NWqO6/DJA0CF4sXmQ6+DsfaXHmoWvmKBpZf4tjLjPHnPnRWjP433SbfpHu
	stnDuiXkFRtZ1wdwbQfC++pszIUqh/FtdnqeL/t34tbKaLk2xtyTdF3O+hBFK5ERCXOobhRC81t
	n1CWejxQ==
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr38046401cf.1.1797419101253;
        Wed, 16 Dec 2026 03:05:01 -0800 (PST)
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr38045741cf.1.1797419100632;
        Wed, 16 Dec 2026 03:05:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm68025166b.36.2026.12.16.03.04.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:04:59 -0800 (PST)
Message-ID: <d8a8bd3f-2c21-44b0-9387-a4bd91bc2da0@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:04:54 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Luca Weiss <luca.weiss@fairphone.com>
Cc: =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
 <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: VsVKZiJ2-vYegj8B1hWCZQw4XyC8dNh-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX1+cW1bXW4Izx
 dcHcmTUiVxgVUJgXj4X1HF9X7D1zRajODi1mv2OzIx59dCjUqMJksm0L8U7igOGPc9xtC8bW3jM
 9z5BM+6IdfD5LJceqP7d2taiIiZSzps=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b22705e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=mpfPiu8ox980EHx7jnYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX/nyc2SBa59gl
 MWFTLSssMbPb9yF1SgFSIyE5kXWBjVbCIYPXxGTYbVDpNIlGznEfcv0CpTnmtqvu4LNhmFHisYq
 dmG32BRW2I7vdMo8J+p/JxNc2qsYSt3rplvEeR7xrUoSPllGyVFtzfIkfdU+ABFdatmMvNxr/Oc
 f4BJeoXtZsGVDLW6TxADbPV14QFaw+YkYW6DgHp6SptUmg8LIRJIffQZhba85RUvdyW7f2rFWav
 sNgzIwkHwaP7zDZcFklIWeVnUB1+j3sNEJGm65ShaR0MDo8pCF+Z7g47D2/edOsyKaN4oCqoQ26
 fzjzZDMcg/NWsFiIcyDLhdjQm/hYDubk0px4JU5seNdGZzixw3BKWraBBcTp70HxZSyfylski1h
 KWDskxi1tKdKLUa8THXXH5rV5p3/HD19kM9AdmO5IHvpVzS8zUlRBpf3R0+vHttBMswrAUoghZm
 ej60pPzFGHfPC1zRR1A==
X-Proofpoint-ORIG-GUID: VsVKZiJ2-vYegj8B1hWCZQw4XyC8dNh-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

On 12/16/26 11:33 AM, Dmitry Baryshkov wrote:
> On Wed, Dec 16, 2026 at 10:33:37AM +0100, Luca Weiss wrote:
>> Hi Konrad,
>>
>> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>>> On 12/16/26 10:03 AM, Luca Weiss wrote:
>>>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:

[...]


> The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
> off.

:///

[...]

> +static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
> +				       struct gdsc *sc)
> +{
> +	u32 val;
> +	int ret;
> +
> +	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPSE);

regmap_set_bits()

> +	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
> +				       !(val & GDSC_PWR_ON), 1, 2000);
> +	if (ret)
> +		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);

Konrad
