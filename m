Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300726;
	b=zbT9oJiExAZwaCZ2RdZ2f81jyQHMnLPZRkZn3d/tfnFHiTSnLJ8dgAR7ePMdnbCgsrMj
	 Q4xoqP0qT3n7bC6x8SINDun07PUEQ059G/pNpydjK5TT99MHJ5H87Y1QKl8HafUdRnXth
	 AmgzweyIN7t1aybtl24vqCGLuAxEd990U8Q09lYsn+3fIxsTjtQ94GV5kkc8jWbFOlmQP
	 ZhxB9rB8OBTPUxkbB3t/iz69GIR/+O9pK+Gddznhv4NwYZLUWSdaHCB3AXlaOG5ipqlty
	 3nkpGDWJ4aDj69k3LnH+qkEIr7guMTu5bvq102QvSxXRfmhqu6Y6UjwgFaUhfj++S4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
	b=rpdRgcvHvN0ATWQGhzKpj0KNtCuSvtXPd01AU58EiR0mL6ZoE73ATWLWEwXysWUHKjHe
	 VYEDl1L/ssaoDpaR4/1q13is/+MlHdLHBieA281O6n8oHBPg3sd1vDPd6QS9BxZzs592p
	 0to1TZd7qK4ovTgg4QjAHEo4PFvXgZOefVtZV6ImnWcyLP9cTa1xfo96b0LMv7DjQTePM
	 Q91/uotPI1gHuZOSjgFoaPtyIjXvDjhhzj0y16uL7Jkynl8P/anrAUNxMtw/CQorSuvsN
	 bahHuTmDK3taFwPl8kpTAcUYYE6HgFG6I1WzEl2dt6+yVXPPx6dpGPU0IEnFbfRc2vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cAuNPv41;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxL1KPHa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74D2606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74D2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cAuNPv41;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxL1KPHa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG46h3603547
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 12:25:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=; b=cAuNPv41xA2zI27S
	2H0BvUa/xCSZ3nSY1J/e0873ocJRRUWPt0yxPpxAbstbaIG4IIxFDiqkZp5B/oJq
	pwOv3g6YzzL2AvZ+GiXDofpipUR6iEEL5YtRLPhNLu223eJP4LSE+sLMwM2q1Psb
	VnLWHn3NXLCS8upB59B4YQUQwIijlwZsQuvhUN1mOMPQxzHIEmYglzVz0OiTi+ba
	g+75o6ZDuFqStrXFh6DtYQ2IOx0rgwc0lLXUC9RXleK43teq9tptGV8bQKqjkAJH
	UF1tO1xkm6B+IcrDS6A37xA7XX3LvQr/CaWS/A9FVtFfRcWrMwOMNOHZJK0bo61K
	IyhwVw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c997y7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:25:25 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso22801591cf.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300724; x=1796905524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
        b=hxL1KPHaQYo/xCoucboZbimO1lYl2B2N62BSATDT9AV01hLhClntjyHXo96OqeJsF9
         t69WbMeDUs6EmntJjz0ua29IvEy8C4a/sVOcdvXdX0LyfOFRn8dNYR0o7OcJxVJf5wvW
         m8sze4XiLVHpaBvXoKYIXvp1HP6ocA2f/YKYVPw1EfKuwYCDqIWI5fvqjETx6gMCdy1j
         TDwME5R07k8+3GZZJtXRs2gJ+J+eKt/JK4xjBrDeGdaIQQiD7sx20txUP2pWaQUElJXD
         ASrgF0OzxEK+OWuLfCsQ5qBxe2ZhIlHR4vOXUaXR6L3x8YqsubTFrC1IAqrrBvUdmCZG
         klNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300724; x=1796905524;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
        b=GIMqXnXEdoZzSFFg06L+z3iWO/1ScQfe9B+oXUZMUii5/3QS1X8KfQAE4SSLiVgDn5
         1bJEjN0uAflweHqeokImaVFtsuP9nJwx4Z844Yp4u18ZOmE5SXA68/6T4nkGHoxGqxOV
         JxhepQxknWa/z3SdzlE9cHzlMtW4rnV+G8dRlgYFfSlD9RCS41Rq56QDqfmqLA51SfBo
         hluCHTuQo2bflVqYyou//wqZVW5INpVK8kqKaqVbv8lZlMVGcjHL5GEkhpcRYFym2qeg
         UXrwyQWNUoPYEWI62af6sUQkW507t1UJ2RBBjwzxU7z0cMRi7UsIrHb5pwUhIeRz+QKL
         6hgg==
X-Forwarded-Encrypted: i=1; AL+hErHHFh7qiW5jfHy3AYw7DF7g/7ZGsFzhmUt/8nlR4JzA0Ic+r4y0Gs910MsLuJTnf0w60gLppGypPzoZ@vger.kernel.org
X-Gm-Message-State: APuU4Z80k7OEbknjyhfd5JUYudFegBxneE578YRyplDxeEE7JWj1JUHX
	kOxwS1sWnvk7wci/5VAludRnubSJvLiIBmLgQxqiA9OcnEnf46SNqV86/NZaikIysM2+3or4dN4
	f9ecJ9IpYmtNBuQy3t3QrbFmNhNNis6Mq4bQvGOhmoqh/XSq0QMR3Kdu+W1n+DGBC
X-Gm-Gg: AZFdTZeD1UDncqlgSkdePCLqcv9DRBQYTBxsytcyhhoQ0qu3sv5mFKS4XDpiwV38Q8j
	eK7JehMHQyK6zZy9lEu6mdRzKROD8ACQ1PsVaGjqN9CEKJ8JZs6GrBMKmfkBuGZ/5FJ5TLeNjQh
	vRIH6cIS09dWe7RNGCzwq5A4Zm/8r1AGNZbQ/dijGThcNlqwdU94mkLPcU7aG/Ej7d4u0j9ifoj
	NciCGn6gdpKt0VNjzN7nHCt276LqzXHjf3Y3ihnsVhgyc/ydK+Jt6dfPtoqEfYx3GcUlrJnLrS3
	GtYIgLwjBQLt7AtMmoG7Ip3Zzt+f3dJTQr6Ue/QVOHjC+dUPlb+Kf6n4rNxuyqwvSQyOA7IhML6
	ErJvWfAXJQJ39HSaxzgrM4EWwwptAQ9RL6pUiUi+iVie8BDdqEZuFo2XKMoG7nm3QpbIgng==
X-Received: by 2002:a05:622a:e9cb:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e2a7cd52fmr18954941cf.1.1796300724039;
        Thu, 03 Dec 2026 04:25:24 -0800 (PST)
X-Received: by 2002:a05:622a:e9cb:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e2a7cd52fmr18954501cf.1.1796300723626;
        Thu, 03 Dec 2026 04:25:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6872asm1420695566b.13.2026.12.03.04.25.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:25:22 -0800 (PST)
Message-ID: <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:25:19 +0100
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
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
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b115fb5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=5QQVrCH12brKHxtpdQMA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: t3ij52QVjKkZKEZ9awQiZln27Hi-qQHo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXxeJW5SzeJ1CB
 6SbzWPq15/WlxFp7mjLHOklEh4Gfer0cZ0PI39wC8HgJbfC78GoUqkUwXzpZLaBZ46huRWGQ76y
 6BjQqlcuVqjAfSMGiGSaj3yYbBf/C4sHbGDcUp6jgM2PCHKLDuOaXzevs+ESqEeJ+71PFeSFMLu
 O2E0u4jE06VGlkjSSC93dIVKpoqwUelQUs5nxAWxMI9q9QMGpLuEmnxO3EF3BoQLfpOktZWOPsz
 F+HKYDeJdbsGiZlB50aVdCneqTdO052U11fHzulwOJq5hynVSsf6icUy2yoZj6Yd+Poqdy7bJos
 H5XuvUvJnD/EjcfH3O/zaF17VvHYQamDIZnpk3Vaiiz4o8LANewucGiIzVraMCjA9isLOlOsNDn
 cA+nUyT1dyQXOC6ANRsvVCf2h2b6w/ef48zxtcNaKj8jc3Cm13J2fm2Zbpe2gPEY3Z90ULJeSkp
 /Qan7N4IqtPoY7IK54A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX8UnAn0cR7DxC
 fw+70vngptawXKfJMjjMfwPdxJMYzp75miTe9FjPq7Doc7Ht9/WyeRGd3UZ9uuwSFDwv+P42QLF
 /e8daBpe/g3Oe0NmTUVIvJc5yR2Y0Lo=
X-Proofpoint-GUID: t3ij52QVjKkZKEZ9awQiZln27Hi-qQHo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

On 11/26/26 11:34 AM, Faruque Ansari wrote:
> Introduce the device tree for the QCS8300-based Monaco Draco AC
> SoM. The Monaco Draco AC SoM is a compact compute module integrating
> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
> 623 GPU, USB and UART interfaces, designed to mount on carrier
> boards.
> 
> The initial SoM device tree includes basic support for:
> 
>  - RPMH regulators for two PMM8654AU PMICs
>  - QUP firmware paths (qupv3_id_0/1)
>  - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>  - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>  - eMMC storage
>  - UFS storage
>  - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>    with HS PHY

Why does the SoM DTSI limit the mode to peripheral? And what happened
to USB0?

Konrad
