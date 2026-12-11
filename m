Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994561;
	b=Q49t1EUfkRWCFn5sSi6iJc+caF2sHtQu6qvB8hNjhETIuEyqRjDpDBN736GU8fB0nstT
	 kmbhm3FauDR+XwzhwzR5treUvp/ogTHSdwMBpxMNlr4g7tgQRlNQJmA3JK+NrPHoPWbEE
	 NLiZ3dJ3awWfVpwt1lpLUTRWcb46T86nd/Bl1ISLi2ltUPvcBKGuo45ZMb9t7w/UWScbv
	 ZvGm2kHYlHwp269Is0UijMYPP/8A+JHcOBLGeMri0vFJ6+aClP+yytCQg7S8KlYwt6FH1
	 ADzTiKjfg9y/iWsV67YWgGjRNDwQn7Cm8KItoh0MAuJJ/f5DsdHYupwoyNtYgHDLwcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QgumG3i18VDD4u+zebLmGwXEGsvHJYiuVZtq9A0V2aY=;
	b=vlO0j53eBQUIf41T7TBJJDaE6QXAQIJTRq8PyqZEyQnFurolNTizUB52ZYFTCzFfxhr1
	 ckw0SuA/weh3YnuSUVPO0Bu6xz0kIiNa/Uw6qW2+j2IrSbIc2B+yEeNTy7xUbpy0z7NdU
	 freru7YzVSh0J5khh3RZdaEtJceWnnONSFBZPdKN8wC0ceeOYXCxac9u0Hd4v3zs3EqtY
	 53UKjYJEGQSkynLGGfd3xGaQQMTfwa7FucBU4wiAT62kG8TbFLhqYJAYiVpyPwAeAuUUM
	 9npmMmm+lNorJNdf1R0Hm9SOph4/SJIJ2ywAklZ6oo5pP3/zq92+eKxXbCsOqTp+Ftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Iv7yZrJ/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A77kgI43;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EF1606A331
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28EF1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iv7yZrJ/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A77kgI43
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCi43115219
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=QgumG3i18VDD4u+zebLmGwXE
	GsvHJYiuVZtq9A0V2aY=; b=Iv7yZrJ/zAt6PE426IRJ1BLa83MI9qSJbx7OBaom
	w6gzu3+X/hgiVw/N7FWG+uWwpSLDxhycjcMV8PWn/3zl88jox5xoeNQjSo1OuZOm
	A6EwPkf0mGWqaQZ5XuwrOYMF/iRypBc4/T6oN70R5MBcIGXN0KoKi4SqmQZTggwm
	5bD2iOi1KB6ZSKdFYqGeIigqdPD10YBcFPPVJv3tLkc8XANXSAEfPrO1FVfMzxg5
	I2CNB6uFVQseQXpiqxQANCLKmC+6Mt1mDUFA9EtdPPZ085hTgJdqLO2bdpNS4Fre
	6X0Y2PPnaS4ocmbOTDYBUmcG0rVE3SunV5FqwDPXrfeeRg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk3ad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:09:18 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso303544137.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994557; x=1797599357; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QgumG3i18VDD4u+zebLmGwXEGsvHJYiuVZtq9A0V2aY=;
        b=A77kgI43Tckt+Lt+v0C0pFP+S25RtN1BxUhm2xahfWjFH3vfXifNimofRQ3yGnLF0j
         L8TRZwUPdkRjEnxLqaCLy/xRMalxTJ0tOcEAhN3Kxo3WUpWy9bcH1GxSyLkFgUpDIKt4
         L3B7n2JgaeIYrLRjVi2t00+OOrUhxtKveSr8pvE4awwVbdkjr29hdrtWk9pZbC69ABUQ
         huvDaa8NJiaYI7tGdvov2PeCEZYDuNPN5/37CbECjkEjUlIy8nRDLGgFqO2Ow6ubX3CX
         YUE3YMId2ZmE+DSLOw0q/hzxP7WYViWpNhug3W7Is/AWBEjrZ4BuEXCK+pJvmhLthU+g
         W4Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994557; x=1797599357;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QgumG3i18VDD4u+zebLmGwXEGsvHJYiuVZtq9A0V2aY=;
        b=WkqRA4ONS93GAMFGMZCAIy9xjmOTR/BFtHeYm1JsZY+fHfY9mf0hHbsLINXPveBEsw
         +mvTmQ3fzqX33vbQuuOKE3rmHXdcRAxsz1ABQvwnidbQDs3EIDlipA6xszUNoY8m5tSQ
         GiSC+toXgCYpXndyCRnzQASHU84/jFuWGmqUFLj6zzh9xxv6NwVNxNHWOcQ8ZM5ewGHS
         69sBzvJhKmCuD4x/T/9ZjSl0N6wJaD/BnwwE1GQgwAkpvuF7MJ51xmCecwei2te28w49
         ZmPrViD94rBwi7dzh9yVejLhf2y/JrEfJtdWLpn9OM4/wksUWEQLLpyQMFqSxdbotqbI
         R8fw==
X-Forwarded-Encrypted: i=1; AL+hErHjYCUu39EcnPF4WTNtv1tPeA5QT56chptXv+WnadeJhkI0QlyFi/p/eVsPGwmlqs/79NLQKFGeR3gp@vger.kernel.org
X-Gm-Message-State: AB4q+uG3y1H+10y5LcVAU0wDrgnjGPUfluS3TMj/IvCSVeR2bRmDx7uB
	/NnBF0kE2XQUSKkXZERYJ7rwsUwY+19+xIPtJIc1n6gv4ek27dKqgZMbZjcDeAnVITb0IzoSqvL
	QHahapiflkr0hAzRNduY8GasVrQhRhPXqu/4AjHq6oVDguOhhUWRbufuulCbYJ/2j
X-Gm-Gg: AZFdTZeqSCWOwY9JFAbpdBbhakaEOeHl+9iWLjIzoaVTWLrsJWFfNKaQyZBzI2S0pAU
	JXqTWpUQ8A7l9cjUoq19YvKdBGy2EPI481f7RPP0kO+kOsDCE+XXCkAzroSoHoOMMbJNmen78ge
	io1JoArmykFbOBLy6BcPA6UJEvQB+8jgpv0rsRPDvobIR7gWoUXoQHEbWQsISFd5o/Y0ir5y3ZC
	emR+dEUVzHLghWagTaSvjsCYRpLzV1TAnLF4S2gVczQ0Y79sulgWmd9qp1VjehD1gLDjQViHYcn
	ui6k41w+PdiORC8PGW+STVDkvvPzhsZdjP3dxaya/pv4czMq1AIYzyHwv4UJKL2w7Ohl7iz/hDg
	dG4a5UOzzHHVwLfnKDpcY9DFkMAtYc2/0d2Tc7qp+vC4zaMcXBQDh26cOo89fCHfnn9mpL29sQA
	==
X-Received: by 2002:a05:6102:a46:b0:7ae:c2ca:8e1 with SMTP id ada2fe7eead31-7db731efd86mr1894163137.11.1796994557177;
        Fri, 11 Dec 2026 05:09:17 -0800 (PST)
X-Received: by 2002:a05:6102:a46:b0:7ae:c2ca:8e1 with SMTP id ada2fe7eead31-7db731efd86mr1894127137.11.1796994556549;
        Fri, 11 Dec 2026 05:09:16 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774f7dsm48365165e9.3.2026.12.11.05.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:09:15 -0800 (PST)
Date: Fri, 11 Dec 2026 15:09:14 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Jason A. Donenfeld" <Jason@zx2c4.com>,
        Matthias Schiffer <matthias.schiffer@ew.tq-group.com>,
        Vincent Huang <vincent.huang@tw.synaptics.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-input@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Shujath Mohd <shujath@outlook.in>
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sdm845-tama: Declare
 touchscreen as a panel follower
Message-ID: <tuhvlres4ybzkhk2xdlnu7gqdjmzz757xokvrcyj7tdbcxzsqy@tvcdpbn7qhnz>
References: <20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com>
 <20261209-topic-rmi4_panel_follower-v2-3-726a9bfd2041@oss.qualcomm.com>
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
In-Reply-To: <20261209-topic-rmi4_panel_follower-v2-3-726a9bfd2041@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX4llD5pbOwhdT
 E3GhtBWq2Zf7WBpcryLqbYIS4n/IhAqlTAPIMzEF/VSYIi+2glyCfKdrLe9L2fqBUoFHWpk7s0O
 SYO02FRwMJFZQV9nHw/ikZgjtDS3QLG/+hT4b0m8JZpLDXQEhQ6bTIiEAzEVx6vjDg2Ayw5mUbX
 MamcqmLrd30YsIfyazS8YXEnjHEw70kTkgRDCUMGNpezoqxh4y2+VTXyrn0USXIDCul17gUOOU8
 h3Bl42z+gTm9CxMrZAMNlDJoEJqHwWXx/E8KEdngXIX/ZFVVxfQ4UJz/4kZjnTWpRvR24Oh5ZBJ
 HQbJ80C4IgBX/n9hxLE9I8tqpM7Y1+q+MXn0t2pHRrtRM9OwVqnuhcHtJuhA8L1eKVp+I7en5N5
 Z5j0v7IIUm8+uXHrBFhscHTSgNpKtwFaFOu0SC3jk4naCg/kiVco6WPy54ewEs6ZStpx8A7ONTI
 j+Go+erC+1NU9cRYDww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX2RWBMRT0opZA
 gGqmO8A5KQSLhaBJ3AgYfYI/3/hJP6HLsSOP8xnfVHtMoj1JWFs7lFqDRElxRXgracT1uhXfhfR
 YgrEOPHRUMKL1nEy4NaRHqG5yez4Jr0=
X-Proofpoint-ORIG-GUID: jqJkw9JRVqCuwWkvouas5XB_w8uQ4HXd
X-Proofpoint-GUID: jqJkw9JRVqCuwWkvouas5XB_w8uQ4HXd
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bf5fe cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=HB5U5TJZTutK8p45CLwA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 26-12-09 18:01:48, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Currently, the touchscreen relies on the idiosyncracies of Linux and
> fw_devlink, wired up via a totally fake supply reference to keep the
> driver probe order in check.
> 
> Resolve that properly by declaring the touchscreen as a panel follower
> of the in-cell display panel.
> 
> Fixes: 3ab8216de2fa ("arm64: dts: qcom: sdm845-tama: Add Synaptics Touchscreen")
> Tested-by: Shujath Mohd <shujath@outlook.in>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
