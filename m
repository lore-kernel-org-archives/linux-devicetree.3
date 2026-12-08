Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723148;
	b=TEyQZCPzvT9GjigyizfROjp1NijP3WYvRYyYMXsukigoXsCLXWDZ/lGp+6n3cxFu2qP3
	 qMfybRIhwTdA2OTjWVoBRXN+ltwFcqi7zYQtZw0uWUMHKf0Y9GZeLoUi6091zW2/hOqOq
	 o4PM6rR2wpjvyLlfula+YGOv647VmhVgaZBuaIZdfSP9WBZ7hlGmF2DcPZjb0zp6LekR1
	 dRsdPkvikvjysgruSJLG2kwABtyv9ZzLU0SAd9i3U/S9BzumY0kl94F09gKXu8n8DBMHA
	 ky7yH8XFfuRp15wLlpYsa/WhRhvX3nLaXSCMviDcq8+rKSKLdq4CZA0a4FE09QLPGjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Vd7+7IcHEhr/bf4mWUug+pMHHhwCDjNWxJxxuCO5nOM=;
	b=z/mx0T1Yp6eumFei2cDGG4C3xxNUSlYi1seifnhDw/xky7TRG/BI89NKF9YIBtLZhtcn
	 6LwkB7Iy7cxHGzuw1ZtXOp8GTcWI19f5xvxU5ASbXBUjTb6oVGLA90ixKHsorRJzDRVeF
	 wmboGTcoNgme5gWSKvz3qP2CcvzyG75X7rWhih9hcLuAYJYG0ZvNJH2egC2cakzR1Fkih
	 x+XYGbP241I/lB3fRJ6+VuQfo7jFp36Q6q1AfNhilnY164/RuYnI+XFPjiXsNfFf8EjTo
	 5fxbgJru4nP69aXo55rT3Lxjtdbhk2oh3nkId1CgyG5OLfMCuwl4psX+0mIs0oWvU+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlNYm8NM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lnq899JT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5DE606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5DE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlNYm8NM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lnq899JT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OIjJ1432326
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 09:45:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Vd7+7IcHEhr/bf4mWUug+pMHHhwCDjNWxJxxuCO5nOM=; b=ZlNYm8NM1d5ZEAQq
	8JgC9tLTWHuyhIV60gV4zkHjNy3GOa9lupS2ldZ0d/tZ6XhFUrLnIJTo0l0DAlvd
	mE7ZLh7Yn9P2PcrTyniXsP5pzxytuibZxjI5Wv8T5mO1Ahf2Kl0Y75ovqmac7RZp
	2UrEcDwO/XDXteiYOBF+tapaOe5u9X0NLo8NMM4s60ZlgHTHF6gut7Ept/EWstSW
	4Z7fAIOvUmpK+HSTGU/Qz2OZKlYTiQinInCDRb25Y6kfnxCrFtDhCMLb5Y6uvSao
	eyVUxGKAAN1gkSHqrulNajGnCEaezB6GY+oBAWbj+ylU+Z4KJoNYeddSktGOuN0X
	BDiGtw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8hds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:45:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so6636767a91.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 01:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796723146; x=1797327946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vd7+7IcHEhr/bf4mWUug+pMHHhwCDjNWxJxxuCO5nOM=;
        b=Lnq899JTNYEedtStbV5uL4Xco+mH0iNxXKv4QI1v1sXU7igZ+H3oxXSotufKUGfKs3
         RJmYUR2RVbvvvq8j2gzMECsqofh6nIn3aJFcOAdljM3N01U9i8qPJenjTKPp4h0eWJso
         C4QF3wUF7X2PCzuHF7u16jzZZGfRQqihV/VYsIMvGUoozDkJT3oxpqyrBVomcNeFX3pS
         9Up8lXWY23149XDRxUrYAMolXKP9XcNxlSaJ2q09mJ/OAcEp5rKYhUajCcaxwgWPxiHy
         hNSV2o2Z4MCOO7VoQ2H690g5DV3/b5RkAIvfllPXAFYHkk4abcVDOwN2EGyzqbTAl8ye
         ZvXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723146; x=1797327946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vd7+7IcHEhr/bf4mWUug+pMHHhwCDjNWxJxxuCO5nOM=;
        b=nzWdQfFiUQhJtNCYMezAsGdZYMPzqrGqaOKIgYIEAFSUcG4Vt+KKMR2+19ILy+Mo+Q
         Y1i6xuZqSXNdEjIdz16xoytREE7eJS9DEYYxVOLm8nbr1o2yBLLqonlDYQ3DQUd8cAAI
         JTakxMfZgwEaT9Zxg7heRrvj9qPdQmHxfuOdyx9caGRWUmJ53xh9ZDwx0y2V9LKEh9IW
         LANrnVmNI0nANiActhQwiffkQ0Zswka9+R/6ugj84JhUwTX0eJmyw5XVXJ2uWaRdj/Fo
         QbQXxsB0I8vX6ZIJ1kZi30KVaW9kAq7akMpjl2JuHHCQohpF9esFBaSzmkG5gGKlsxqc
         m2Lw==
X-Gm-Message-State: AB4q+uGA410lMDbR/2pc9JUnil9gvCY2+hj89sM09Dmb2FlEj00wTV89
	866Wsj4RG+6sscvp8DPlmonrh8+7yrhZl/ALg1yeCsKeag/gPAPdeZjgwwELqcu3JVzhjdwzKQr
	1fBiVPeS7HLfNDYDlsn6vQKgsBZmJ6U2EAn05APrZyikEggi70BUWQlslApsQFussildZa19N
X-Gm-Gg: AZFdTZdUUOasgiwdc8gk0B3gzsDkLbF/fwhUMs7IGXFDb0gASRLaUjYfMLbgfgbAIkH
	uEo4Su7epct9W/g52x6Tw7iU/XBTamGRUeyztQz9zMbZu9tOz8wS8rWia62LkgmY409yWpehTX9
	PCtK5M7bED14YaFfOvbCtRpHeCLfh1iJWo/VY8bA83FAH9zHZkmwEIZyANiYaAEJGRN6swi6t4V
	Wz8ojJa0cKv3518lMZOOTnto7ZTbKIRwaLXUADziy+I+mAvWXHtr954sksUHw1YU6y7AAgjjJlY
	8B9437QEjGS33kAoiYTlnvR75MpvbVUyVly71dmhRtKs5btKAyFm7srw0CbU9kmWlaia9pM3iqo
	3q0sQRWR2gT0ExDqIoBbmWNtPr8dygnpY5ycCOGWLcNy6W0KL+9kfZEUQEgJIcCAa/ctVYsvgxi
	oA
X-Received: by 2002:a17:90b:2c88:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b5e063ec52mr11309311a91.18.1796723146075;
        Tue, 08 Dec 2026 01:45:46 -0800 (PST)
X-Received: by 2002:a17:90b:2c88:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b5e063ec52mr11309303a91.18.1796723145599;
        Tue, 08 Dec 2026 01:45:45 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbd4009sm3570028a91.0.2026.12.08.01.45.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:45:45 -0800 (PST)
Message-ID: <9a291ce5-2008-4f09-8b44-93dba2756461@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:15:42 +0530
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
Subject: Re: [PATCH v3 5/6] arm64: dts: qcom: glymur-crd: Add ov08x40 RGB
 sensor on CSIPHY4
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-5-29cfeb218683@oss.qualcomm.com>
 <sashiko-outbox-256060@kernel.org>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-256060@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfXzbZBpKTRX/BN
 pnF/nOf0lDQZYLlLzNQzZnmeU15JGkS75YziSgx8BAB66FwvY4MUERrM+IOY/HJA+UMvm4VLSuF
 tY1un1FTtepScMZAJzEBiSsyR84dyZA=
X-Proofpoint-GUID: NsnfOWAsXzT39N6Zfa1lILj616MklLZm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfX+K5Vrpq4mhhI
 0RPf/nIMonVqvGgNrWiozLFx/iUV6/WPvk+HTMzJrYcLiB2hmaI9eMqeTfs6n3Mzgpz/A2INqfW
 hTTp5eVAoBIurdK5dzr/ZPZm55Nebdb0wQjYFTrfiAi46SDrxA4iYorCyIoCabUhBlXQo6IQfad
 Q37gBDnYFcqbPrqqLcIAD66G3s459b5TCID1vx7pJhXZ9+hs/QNQxGMvlLkT2l6cuJUtPbSwwfa
 2AHTBQP0KI+FppjjnttY2EuVPDZefKbgncbZFwHwu+NuOGRm40DO9zcP3/9mbZgB7IBr7gwLRfl
 HfDFTtshWv2Iragf4op2EEjxTHMRS1eH0nWRJ/uJRl4xfKWgdtH9f29qNsLPWytupnPogJU0Mcr
 YtVu0ixhA+3vJkRY04kAkdPW5j1Kn99hYTTcpoUKVVGj7Y/ZVOnACmLHcvNEOyM3VuiiN1bAR2K
 NUrHlpb6uoS8Qks2vmw==
X-Proofpoint-ORIG-GUID: NsnfOWAsXzT39N6Zfa1lILj616MklLZm
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17d1ca cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=f61dwKNv_j0Hk18n2J0A:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080031



On 08-12-2026 14:45, sashiko-bot@kernel.org wrote:
>> arm64: dts: qcom: glymur-crd: Add ov08x40 RGB sensor on CSIPHY4
>>
>> Define ov08x40 on cci1_i2c1. The RGB sensor is connected to
>> CSIPHY4 in four-lane mode.
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
>> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> [Severity: Low]
> Should Christian Cortner's Tested-by tag be dropped from this commit?
> 
> In the v2 thread, Christian Cortner scoped that tag to patches 1-3 on an
> Asus Zenbook A16 (UX3607OA) with a 2-lane ov02c10 sensor.  This patch
> modifies glymur-crd.dtsi for a 4-lane ov08x40 sensor, and
> glymur-asus-zenbook-a16-ux3607oa.dts does not include glymur-crd.dtsi.

Yeah, I missed that. Will drop Tested-By from this commit. 
-- 
Regards,
Nihal Kumar Gupta

