Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046893;
	b=BMqc+N5VglAypvfhfw12nRbAaNc5+LcH0YZBI191cBAspZGee4d4X2ehLaKWxdZwshl/
	 txZjsxvY99wgYpwNqXMcH9KOUzksojCCwwxR4WMk/858c+YEXvWiKlY21U1kPBV4Pxk0g
	 lINq9SUjKyvX6ya7HAhCrUJmfg2URT9MnDf72JFa4B5qzDyv1c8r6rURSnqsgHPEOU1u0
	 tegnpXpO1JZHZzB68GGGbbBq45ZObFTWV6Lr4XN8e8gQZdv/Z8tESfJq8/F4GQp5ED6QU
	 ERB5ou6FCTyfCTxYSp1Tkr9Yuk5LegU0QHHG1R5urw1qoSunEIpQgJB1+4v4Tyz5YVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=;
	b=B9uRQ+tjeOzGsWAyX42vjM+cBK86nkNRdoqAeRhYBbK1NAA5TOU0b0ObWjgpjoQsNIIq
	 JYPjXr4g6xtRfO9ScHpM7NJhLehKrLYjjW/6Vt2mv0gUkTRC+TgRsqyyFS6pe5HyRMpIW
	 XeXpa29hHt9JwV/nHqccvoKi3ZpWhjJh1py4Yx73pRVFIaAIc+oVIVNKK4e+FXf+Oo9xf
	 vBs/g6TC8FFIVK9IbuI8Pbv58rArLnDsichbHXkjQRJ06tDQPP2vO+LaK0WzlKyk5+W8C
	 FtgUOaqjOZMfU7r1xq5KQ4Qhy/sDdHFTVMBpOJ7WO1ceyWms35O4Wj8D10Y/FfRZlpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pm4rfQdZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHvbl1f4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D734606A32C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D734606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pm4rfQdZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHvbl1f4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8YVp2486383
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:54:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=; b=pm4rfQdZSeh6feu2
	ljQgYrzM6+1S7codY0BExQZQoSE7wPvLpj9ZJIQm7wBNrjvXecEY5/nWG/9nXQzO
	uljdi2Yv2ZXWO1x8LFUfP73x7JUI/WqHqitf3jPFFZwBzcOXfWAlS09zMoy+aI8G
	YBGzSqIf3yI67JMBN/1UzoXGZSpEcSPjfNG6I+3JX2wlnp9N70Rgv4cRYGvQu/C2
	d5l+fXgWxzjkOuBVrXTu2ZxRMN+s4B/u2e96Inuf7pUeLg/5q6j64X1PC6OJg5tp
	hO6RSlvFM7AOqMs75stXnNNhi18bRAEJrRJAUoMenEdyOQO+oBr+7WNuqSQ3KpT7
	TZtJ0Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hmt6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:54:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so22837441cf.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796046891; x=1796651691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=;
        b=GHvbl1f4G46alW4M3o5zPE0sRKIf3dLa+cjG3YaBpuVBvjqBQ0Y45EQR6NiNANY25q
         abrHZcN0F+lHAZBSbvAH7mmaJR4S1M75T6xiW+qD7bZBuVWBWbmD3D+xKlbvybyJ5Oop
         Xscg9/0h0r+3G0bPkd+kCi+TwqafXcsRvOnr6Iv+5qUeHzSje0ppipWn9RaftwBVGK7U
         3WRryFosvkuaTtNcSkq2w2q/9Y2GT7XEUZIfL1BMFtE/fNHzvwaXBHGxuc5lkZ5JP9jW
         lpypB8SIekwfhgowT36vAkb3VndaZmA9imy3mvrST2OxJ8IbRBR2XIJr87YjtGnc1kMl
         Oz9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046891; x=1796651691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=;
        b=aLgjFbQKPMVLZsINtRxcC/iVaP4h7rHWwMrQfFyJdGOd/R/WtyyY30l67tRnoDTeTN
         sB93ppkGNEuUim7i1TjPCv36SKC2DY54rb24I2vRnMCCCeeYjJW55CGUMWadZYFL++r8
         KfCEQk8NBsVdCr3JpG/56IkxCfGx02qSrGehthnbgkufKoNy3b27J00AD7vioUAtpl7d
         JfsPCUWpMg2xKzTaocDSfgIe6A9vO2hqKoF1+Wa/FyQf8SoeBe29CZ7zFgh1svpfBt6t
         a/wKW4fhJFT+sX91GToSguPm2s0zsGtdRDbMzdpF4e0SpZucsELKNNaz6lifUIzXAlwj
         7WGw==
X-Forwarded-Encrypted: i=1; AL+hErGUjjOMq9EoehZS9QkF/pKIJfhYe98SvZ+R1xUDN25rxua7Iv6Ww2X0QFQ6reKcI3OdRYX0JEXKNa2j@vger.kernel.org
X-Gm-Message-State: APuU4Z+QgrxGrYnfxUHv+Yy5+nRxUr4dhAPdCdzoHCn4aGk/CxEWSNWb
	RlB5QBSiEpQAVtxp0fE/cI6ZOcGeyLkMTfmn02/96FjURL+WiQPoWsP5d4+Kc89+tB4yuFh6u8/
	EyqVvLsmOLwTvDAnk4O+kWYmtYLhxulnt1ecaN3H1eq8t4QTZBjb29JJekpX9FKYE
X-Gm-Gg: AZFdTZeNcgrm9cHPfh7u7/s8QLC+FgV/iz713t+dSqyqy/hUDzSEPYnvHz5GvpAZkFH
	0W65gOpFuO8VV9jzZSa3zKipnK9AyYTck7ZLvmYFAHymB0pbHWUoJ8+HnBt0ZZQQtBNtRAp83qT
	aBhVq8mIKpVRBViVxXwiMn/LESaHetsSE+noKdXIUPf+zyr8U46j8k1kf96AQJb2zYQ8B46332q
	IbAuf3EUWw2NWjQ1tAEp6Io8EntYZL5n32s3aPYsMWgeWshTGIHYUupgy3NplqmK+s7/oCzCmwO
	FIe3cVHLvNe6Gth6j1SLmSQxntV6HrfZXivwRhd5ASxk29jMTtfGlFbig+/8vkubkcqjPL3RVOY
	y9BsQZjUa+5699wA1AFNWYi136ufKF4rrlqucz+tGNmDqKt2vwAGvA6SIG9dInYIPEu270z8=
X-Received: by 2002:a05:620a:5636:b0:949:436e:45f1 with SMTP id af79cd13be357-949ba6c7b41mr6283034785a.0.1796046891563;
        Mon, 30 Nov 2026 05:54:51 -0800 (PST)
X-Received: by 2002:a05:620a:5636:b0:949:436e:45f1 with SMTP id af79cd13be357-949ba6c7b41mr6283030485a.0.1796046891073;
        Mon, 30 Nov 2026 05:54:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1180483466b.75.2026.11.30.05.54.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:54:50 -0800 (PST)
Message-ID: <7d88296f-faaf-402a-aa2b-b7eba349cd2a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:54:47 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8750: Mark the watchdog as reserved
To: Sasha Levin <sashal@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Komal Bajaj <komal.bajaj@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, kernelci@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261126150048.2221469-1-sashal@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126150048.2221469-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: RmphptyLcpqZzm7JoSHACwdOQlN8ZBV-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NSBTYWx0ZWRfX8U2raDFGc3vT
 bCct6c7MWssvc7QNNRkMyf5kdtCG/TScdHSrnak3gvn01tJ+6uOnobeaK8bE80A52Vl9ob3prXU
 vs94Tbm/cjir23MYThZ9dma3djLlmqg=
X-Proofpoint-GUID: RmphptyLcpqZzm7JoSHACwdOQlN8ZBV-
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d802c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=U0zfkUukAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=JWYu-kJdx9C9BxPK35UA:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=rXRU1dkEVDZ1dOovDhQH:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NSBTYWx0ZWRfX7ylSXrh6k7Vr
 VC7YZnKpHyzWERR/A7ceaeruKQ8iT6Ctr5Kachn5nH7VtA7CWnXY3/vowuF1KY7c2RVVeExieCd
 qxwiemaFCDD5vx8b9mWCRfSCGaUoOCXU90iY/EDr1yyMieW51QwYEDNW9CQvFoTNyNz1PK8bf/h
 2dQvJvEaT1vn5Z2ynkg7W+cWJP27AYRF1eMIBIHO4odX/qyOo/YzpQqn+YqSNDOukH4ug+VR176
 dTf/HeCxAhbdpRI1f8AQ7Nlgu3OPk0bXHHxm90tXqixoCvX3JdKGGNnQVB4fX4K22Doj4mBdTWp
 Tzf9gaTi+jtcE7hI226kBAqzpnPPKbTK7EydP40K07WvmNbwjTQjaxKAtgmzVv9+DnRGoRuTBO3
 hTtgnpQIEPVB5fDrIr/2T3Gqubq89OuNK1s5Q9oilv3mlrMo/M0Gx3HHWoORKlAp1jItz0Ld0d/
 NPFG1EfgGh7iI3DQGMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300055

On 11/26/26 4:00 PM, Sasha Levin wrote:
> Since next-20261110 the SM8750 MTP in KernelCI panics during boot when
> qcom_wdt probes:
> 
>   Internal error: synchronous external abort: 0000000096000010 [#1] SMP
>   pc : qcom_wdt_probe+0x374/0x460 [qcom_wdt]
>   Kernel panic - not syncing: synchronous external abort: Fatal exception
> 
> The node has no "sram" property, so qcom_wdt_get_bootstatus() reads
> WDT_STS, and that first watchdog MMIO read takes the external abort.
> The MTP runs the Gunyah hypervisor, which owns the APSS watchdog, as on
> SM8650.
> 
> Mark the node reserved, as commit 4f8202061737 ("arm64: dts: qcom:
> sm8650: Add watchdog node") does for SM8650. This also lets qcom_scm
> register the Gunyah watchdog, which it skips while a "qcom,kpss-wdt"
> node is available.
> 
> Fixes: 6554c11efd6d ("arm64: dts: qcom: sm8750: Add watchdog node")
> Link: https://files.kernelci.org/qualcomm/baseline-arm64-qualcomm-6b071ff5286e1965ecb6e758/log.txt.gz
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Built sm8750-mtp.dtb and sm8750-qrd.dtb on top of arm64-for-7.5 (W=1),
> not tested on hardware.

I think the following should be able to make it work too:

https://lore.kernel.org/linux-arm-msm/20261109-qcom-scm-gunyah-uid-v1-1-2776343f9a3b@gmail.com/

Konrad
