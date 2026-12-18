Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594328;
	b=oV1KKccwjQEERClVFSEHaNA6O9SeTn+I13tN/Rlwlg9dxF8mxH9ENLZFVfv26CHQvNHy
	 ZmjGpnytLZGRCe514P2V4VZ062g22MoxnZNYdsPveD7UeKTzo2YhO3Koggn3weJPWDyUo
	 r5TyCkcyMmLXtNoB5DeXpaUcoJf3i6pUzvTNOoYFuF4uILWNpyD4fmP/yt0xtCKFT1K//
	 N0//YiqyGaT7b89kUhLCJ+XeyMnU7YYO2m4ngm2Z29+8HFZycmIZL8af8zx3HaL0C1zBF
	 mYkZWYAjlY10irESrlxMx6ADW7vh4XovXGRvCWKVl2P3VmaKj2DGItKsajpudfhV9nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
	b=OWQIf/yHnHqSGZcWg2ucsalIK9OUszzMB0A2H9bTAi5mjUfTQxaIe7K9fLn7/03MRASk
	 htCDdX2NU//xH20d2woXyncmvguYpitFr5W6+36KjwtqBqny+RgU2bqKF0khwdJ6qOd5O
	 TK5Y0nZ64x/U2vkTiVHcTB79QaXRwEj9OYJ8Gz1OBpY9F/oVh55dFlGFp96+z0kzSHc7W
	 ILWzW86ImmqJMsO0ac+FLlMOyxzip3amNLgRF3xV5W+YGDUeHsRt6cqXBDq41knK4JmcO
	 T82IXmYA1QlLtSDqIPmA6Tddh6IdPZMLl5G2UMFGEdyKsYZGZS8Lg4aTdAmqn2cZcoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsMwYKIe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7269606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7269606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsMwYKIe
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfnnO3727571
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=; b=GfnLURZaOAYdHdLZ
	oaYTMVciUt4JC6xpFzfNZLb6hLJczh5IHf1RoHc+4OWE0tjO44+O5b7/f14zl8l0
	UwH8Dwp0VIe3waraimjeQbrTrQbxjnBJMEEg1lezI0LKqjT+JUlhlF7aickwpDme
	NNDAU3QMMUFWscHV/9skfmRdqvSKsr7Ywx0dvbS6J+KE2bC6xYuPfbkFe5TCIBxQ
	AWhnaty53WcVLOy95pjJf4aSyVSa/FVPfmaRtnYO3n6ShZ1FxAvnKtik9867Z6KJ
	UyGQwGHYuh74BqCILFtnNOkB28wZSIQwTC7HJpyE5ojM17nM72MRZKw5mrJ2Q3Jx
	AzVdDQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea988h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso4565971cf.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594326; x=1798199126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=VsMwYKIeRc99ln5e5glgZav1djpdoqsNOSIb88kgGOXLzJfxGOTLrR8OHExOJgduDw
         tDj73QYdSInAXDpejM9iwLjsovVCXd7u23Lb9m6GIEawGKFkSTTvImLwNgO2tBMz8fux
         dKe4JKwZkOS2WLVdPWe5wutF4ly79ZnxDHdY3TiLh89wh3gNemSLroGQ9auVp54tTwTc
         mPHytqdNOVmNmvlbY6xtcjc6gQXfwBqhR9f4IWEJq3fteWykaV4Eky+/y/g935WB31Qf
         afRdry0W6M6kp1//g/IsEA5kT2qUmiQWRl0F7P21994hLKLQ4ihcIzYsRv93qQC23/BB
         /Hcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594326; x=1798199126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=OTeK/MCRhJ3RK26zh2gTxSwwWxKk0ajxyIRtkVRfcGUPpAkTi+mHEoHOLS74isZyPI
         +D+FOulNyAL7Jjuq5OUKwHmDma8wsEKQj5dAGHvhcOC9dEUZaZFBv9vae0ZUjvh4s3E3
         Myy8p6wueumN6T69p2KCw0KD3w4IJdTnci9TGkzmHQHzqkKlLoFQmHJkjj+JOFV93AGf
         fvG+vy/e6s5j+aWOxnz3LdFFedY03XbxY8jQ8TVZvaKubPwdECQwaZuqTgm08UOAs995
         xTPvIxD8Royj/0B/SzgBzq0HkzcgVPD+seiZglPnZU3YjOPo9bS4+7rxr1GFOugOmJZQ
         lAWQ==
X-Forwarded-Encrypted: i=1; AL+hErGFyaNo4f7KI6YQ7hBsiEQSPDTKm6NQbnQNNDsFHHOYy1gB1B5ONOgCyeukmB6onmONMbl9VOeXrbRT@vger.kernel.org
X-Gm-Message-State: AB4q+uGBD2xg6Zp954oh71LusD1+8kz9voptgzegZwo0t1/PYv/yJaBs
	B4IgCe5zWWuocs6hVeqB0m1HRwP9ydF7GVKGFB8cw9qia653stwZTsaU3a+Wa3ecN+3Wm6JEQ6N
	Wma5YxNIHCANlQO3ezWjkgyjnBlV7+fkuqXtHtLACV/N6oR7H0KGsvLM/36xIwAhd
X-Gm-Gg: AZFdTZcTVEST/dqROEMoA/qLIklv5E8E5wEjN9FO8YZrRCq7eisYauJ92nGeBHiX482
	4dPIeNzM25ZAmHFSdOzvxzOIQnR64mRbh3Rvc8q73ebx8JW4f0HeCSjBkwoF56s7RHxD1aWWd/X
	pgptEYnzYn9h9PejDMdJwmvc3fMVszccoMHyxViK4t63726H5FXxStaB8vTvu5ZYtd/0YFvZVdw
	JfbCpkeLJTQt5e9nTzAlDsLDFhwpF2V0EZMjmpC85NxHWI2Cz54H/UFmvaFmpXe66rIQ5us+Ybk
	8ndjLISZqBvubDKuyqA7gVEloOcG0FWxGSbscwCyumPmbj2fhhyazVbxI7ZcjBm1fLvBRJweGPo
	NsqfCkyxyCZO0IllGeMYjoImr2mJkfPHpsD58lVbE20H96KRsLOZQMpjwG23FhmQManTq2+38p0
	5cwmEdVg==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90390421cf.3.1797594326021;
        Fri, 18 Dec 2026 03:45:26 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90389961cf.3.1797594325451;
        Fri, 18 Dec 2026 03:45:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm260003966b.29.2026.12.18.03.45.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:45:24 -0800 (PST)
Message-ID: <8a5a222c-2998-460c-a604-0cad2376eee7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:45:21 +0100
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
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX92v2rD5n1bTJ
 LqGRCiQG4tPcc+J8eqTdcLPhJqvZaxxDWVItxsr728E3yaLY5Nge63bIHOpvKHoA2K48SPJRYyX
 G9I2DLnS5xbY8V9X4AxuQrg1UM/EQEYXw/nMNgjoe6C87yC7N2hOxRb3yUfQF8aQ0OKHc+okQyD
 dNsv2DsYpCYWoYBSkqLgeo20ttnBl6JRusUFFECrmpeKWjSEZSJN+/F2FumgiEcVYl4jb1p2OFh
 SwhxekC4OTROl5g3UYQp7A/yGsHRZagsBILLuCB7ubDzeb+byE/1v1S8LiE9V6VkUhcbDUoBtOZ
 O/QnQRWIjWD1lYNUeyaH5H2c/FyzbVfOiKkl0KO/dvhJI/bp9pX90DtXedZ2Nce3T+SbYbBJTf6
 FyxKEfLAbSqZyP37F1/+seN7VcNKvMI6uc/FBebmxdi9oJobWBFU6J5PitNyEQzN+gowHeE62KT
 hrWQLVO/3VEnKTQO/+w==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251cd7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: tPnJb5wNcnKazo-zNoomX-q5dHHGEusv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX7htC+Cu6290k
 N/LEZbZ1cHvm0e6N4UFNHjRlavNwlt9sNgIsbWuUvzY6iy9pvYUtNef32erDl/gnuUShgPYc6K9
 oevamOhcdfISq5dDTeLwKZexxiYSowo=
X-Proofpoint-GUID: tPnJb5wNcnKazo-zNoomX-q5dHHGEusv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

On 12/2/26 10:59 AM, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
