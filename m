Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728384;
	b=5WsdQ5GoMcny3pAhEPEdEBm2pwAAKYGFiSGybkGvygnzbGNU6eYPRHqYAO/sQOpdYcz8
	 a2/aKtKu4JVE1eVzsBBzput4ptpjzpVm7GKI0+UVQ8ZAIvFbk3q2Y/3BJMwTahPLlgEah
	 Km8g2r2WQmf9n1xDGDcpo+UJbkJILRwOXqmPHwMdpGS075dNdw6NsnVmHlnFEoGoqOU/c
	 RHiyN4x3SETOgO4oEWKEIjC0Ho43tzEgPeTxjxll5SwXVqAVqLQDP9wNCPOy0JxhmD9A6
	 Pd1j6BRqw0uzCRAN0/M+426/Icsi9R7QOGIG+qy3IL5KoVUgM98DqdS6WEMhC+aoCEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c18sNSUNw7RjtU4d6DWmpsbTeZi8jVxctVp+g24UXoE=;
	b=QDZZSo3dvwwZVRYMSkOhOQb/DaGHnPR//cOYqI3TmhE9IHctWVbKbzvLI9TwmkaIDvH5
	 evaHdTw/WnYEr5xImpuKvcq/ZebGfnxgzzjZOdQwHH3ugRzS4KLDuCIJCZ1PdE6/VZgtP
	 289VcCGnp2B1Bs1mmOka3FoNrQEgUBC7uj854jiynDxmFCT2Rx3tBaEopzkxAh0h9lXva
	 92k5na1a1ITraAPu8faps0BjHgO1MzkQzm27zB5XmVQgOQMq9F1pgKMYZDQeahvyCNWS9
	 bt5Ga9+2z4+zac8wg8iQ0LT6XSs5kO7O9AAjmI0mrJydvbVMT564tMy5L/zm0F54Tgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eVjeEAPP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E4QvFHVs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0CD606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B0CD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eVjeEAPP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E4QvFHVs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887Ltw2872513
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:13:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=c18sNSUNw7RjtU4d6DWmpsbT
	eZi8jVxctVp+g24UXoE=; b=eVjeEAPPPWT0ktXKvbnpo93fWfpgLd0mrRBzsBe5
	3rOGdOufkUFYW4pvR2GR76X0YdzDUHoz9jo6B4RGlbX2QoH5ata3UfvZRy8/zuNl
	hiFo3iuqHrfTsZVi/VdrAKXolvkNnIYH99QitJwx2APpH454l+/l6j4drVo+DUN5
	j4JY5WtdD1iT7zA+uNhao3x4bUk2qlgtlwBlmHfwZ+AnGpkZirtbqmbxE+Do7jkh
	j3dfq4O5y7OqdYrLSFBS7Pxe8EIXlYKDQRDlyAmrsthwAP4I46trriRdltgIQZ8R
	BdyRsMvnRCsW/5l7IKTRWlNJvdVwdkaESZD306ISJAe4vQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8n0k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:13:02 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f11506ad1so2558743241.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728382; x=1797333182; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c18sNSUNw7RjtU4d6DWmpsbTeZi8jVxctVp+g24UXoE=;
        b=E4QvFHVsiESXGC4pqK8kQ4rrdY0ZnZbYaX4Vrv8v7yqKtkUJg2818dY9EkbSQP1oWT
         WddpntVCVgeY268NVMlAHI7IF664JbDFwGnafZJ5nVsj9zRLZarT3OuRTadcoI0DE74s
         S3xh9GqeRYeX3zZyEf+G9yob57igVF9zSI1U3JuNCiUi40QmWwDvMPHFadU2oDA6VEL4
         JFUoYrdDIOGnFirlJJsLOTRQWB6HSZVD6GqZnD17QsdaH5WaFFKUPuJhZkfFJnnUcACa
         0qv071ljNVdwPWocwnRKEOA+VSPGQ6VBYaKECwAp8YrfMgsqXTwlOcQV1qRYBw+BHBqM
         q24w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728382; x=1797333182;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c18sNSUNw7RjtU4d6DWmpsbTeZi8jVxctVp+g24UXoE=;
        b=gNUzOBAsMyhCI0iuNzY50LuX7IjA6J6M6LfEdvObKeDafUWjWDaq+m1S3dMkOxI35Q
         tgLu1bYnAxcVGAXDSdPXzKQzOkgxqDPF9+Y5A/g/RUATmQ58SzHLFuPhUIiUTHukEa86
         TdZ1e8eAy/htIcYiPyYVfH4ZuYsWPicezQkhv9PzHiwnRAajCyvjwOgflnjf5zp3hYg/
         XYGfcgexJhBrqjvYBJJFW0dPldgna3gWKM202zmXrfMWXt6Ii0n4zE9F0EzuxIbpJs1K
         yCdORXxcX684VFN/JTcgVguyzK5kQ7zCT0Gm8f7Qmm6PN13O1clxEg9raZ937q0S7daa
         VlLQ==
X-Forwarded-Encrypted: i=1; AL+hErEKDr1xF6fJ0+StybwVh5qjvL9V4O/OmTxeLdt36cgcrV6Feox1/i9fH58dXhLwM2wBziRLp12Oqnl6@vger.kernel.org
X-Gm-Message-State: AB4q+uGgNfddmA6MAJ5SymE62cRV66iLg8bK2sEdQg8hNSNk102D+jZP
	ThYdFsGPgbsSXZA2CDopXlXcpSUzB2onMf2KlV2CTkz77YddVLvdB8baYzP9tubRRqFoMoF+0qt
	9/zIgl8Dp6oAGy2DMsREcWiuhDkgXR8vhNkAC3lyCRRTYqZd8h8XVZJGrTPiUrZ2B
X-Gm-Gg: AZFdTZdKA0pOb10WESIJzxFM4L9965DnNvrggtaefC3inSjQ27u8NWqGD/J0G3ET8DY
	q5kZ1AfQgaBMf89EPGTGVeusNKpZkLTir2ZHSHJngAK3/BSd1IIdvhWdcHpj2ZuiYhdBxfuUtT0
	6RRFRABuRSNKEae3CM+47AzeSZ3EIxhQiFbnH/XoZSJqLlgBJ3KdOvfh/rzUw53P5rfPaNBVKTs
	dLFGxov4h0jtuzOxeCQTE8XENLnKiKb49P/6b+vSAnITHILNMcBlyxBS0RXH9Da846L9yR1M57K
	nwZTIRUncnFxFD1UPzn5pTRnEOZ5MVFSauZSPXnWhTTYIzVbYk2ZdwAcq/iMRjrJyRYFf/1pq6c
	dSVcIAENhh0Wz8xxn0Kv33U8otG52gPJXvHakxvaEuDr438CsmF07oDylbjoF
X-Received: by 2002:a05:6102:689b:b0:7db:2152:c821 with SMTP id ada2fe7eead31-7db34184207mr1673257137.6.1796728381574;
        Tue, 08 Dec 2026 03:13:01 -0800 (PST)
X-Received: by 2002:a05:6102:689b:b0:7db:2152:c821 with SMTP id ada2fe7eead31-7db34184207mr1673243137.6.1796728380961;
        Tue, 08 Dec 2026 03:13:00 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9966492f8f.19.2026.12.08.03.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:00 -0800 (PST)
Date: Tue, 8 Dec 2026 13:12:58 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] arm64: dts: qcom: kaanapali: Add CoreSight nodes
 for APSS debug block
Message-ID: <x5havzuwr6bkzao2mszlnrrsmw4ixevmcbn7c7qnoj3quk3eyx@kz6ylzuf6xaq>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-3-4e3f42b072e4@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-3-4e3f42b072e4@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 7CYMY4lSgAVI4KT4v1d8mMCrtCsQRCPO
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e63e cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Y4ElfvY1W1FPfAZC0MEA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4gWUdv0uIMIZ
 8Vqqo8N2iN3lBlSC9jxh8gNEtbWpMTxS+kNvy5hJ4h9cuZjXOzJtnYWXXC/dD9/JA4d1rE82LmP
 5GdfrTfGJgX5lCJ1Lxy6pjbWMQgPvls=
X-Proofpoint-GUID: 7CYMY4lSgAVI4KT4v1d8mMCrtCsQRCPO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXxks0tI/Gc7na
 m6Gt1EL8ejOxY8jeQeYhcEn59aoqFJrqsqrN1dgbFLh5UT+9z/+dz+5tj38SmLeVS8cMbH29TAm
 FCDkgsVLzFkzX+Ljc5nT1c7Ul4ITKz1NOIEDutJv8JRu5vdZlojOR0h50Z67UdlBxOdTY9WFa+T
 0ExzWPR3gsnrltm+6DTmw+JYZ+hxk/WdEiGrdNhKx8xgY/KFV/xi/alThgMdto3IXLqWNFhV+dg
 4ozNS7qLdRUf7+o6xYyPLGewvsiN9vSr2ESKZyA8E68L7uFKF7oR+ud2ULRY9F/geP56DBqt/W5
 e4CWKE1yctdnN3C0b+/3dXP1mRBsMDc1DloQYOzfIr3OKCflGUp66JfyKxySCZAlmryS0xb/0AQ
 X48B6aMBHKuGWnHJyOQvJmY9NG/ue1rQHOAXyozyLtdQzkuuT94TWGYUyAzRMGkHGXZxh82mGKy
 +fVZVdCrjJ9vfOmJoBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 17:57:05, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETE,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the cluster_pd domain to
> each of these nodes, so their power state is tied to the CPU cluster
> domain and the runtime PM core can power the domain on before the
> devices are accessed and let it be powered off otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
