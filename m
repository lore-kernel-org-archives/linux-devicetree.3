Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876134;
	b=DFJEGvQK4TgQJo7EVsa39CQ9AY4mhcEmL1XD+Z+poyeveoQcCFVDVrhMwltb1jR51WJh
	 8aTZ2m7fIoJwrz2cQzc2Ow6b3UdzSIA0z0g0qjkbWtxcnUfCOs3H17H0QqONa0yV6mV+S
	 hS+l+PeOCm/ZJHokZr6rSR5CgVacRM2/LpT9gpQaq+D9rHuElN55ztCGvWYPM0Z5Wdn+E
	 j7rfPCqXa6G6yz29EcU38TFqvGCp3U4SihJSFa/hJY7AtG7UB4MosaM5MBY0yblzIBIdO
	 7ZAQqfMhujCxI2w9JO/NOOtSSqvbd/p8vsHX3qX+VYazc9kCyzRLkA2vtIhlefh9iQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p/Fd8TeR1zYCoixhUnkZsilYFHq+vItGQj7nw3rkeoQ=;
	b=1wHfd+IEfa+Amadk+m6gJucfPWvc8QDImQJQMUz9gN1m0DutPDgqT1SY/jRAl++0FyrS
	 k7Bg95Zvw2SdgtKQYxkHbaweMb9CfOObm5BMumrMlNBdf6bRab1vd9CW4qjHqcBdlc9k8
	 08isiEF0T0EhNc4jTt+84xO9Ej3j38HCWvbGVbeYdo87SSdWksHeVXgrdQy0QUlvqOXpK
	 tr1PZJO1F+Cww14j8Vi+3TVDE6O3GXS1GQ6xCTMxpTQxHliPPZW7vO44Czp3ej/AbLcgd
	 U5FtGsWRRx43PDD/LjTr0fh8NHn5FRvTYdJ9kldE/IEjmUnCkwGnF+tCLef3NB/nudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7ttXr3m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/EHD8yx";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34168606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34168606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7ttXr3m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/EHD8yx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LLSg22114847
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=p/Fd8TeR1zYCoixhUnkZsilY
	FHq+vItGQj7nw3rkeoQ=; b=m7ttXr3muYFJXMq4+Ht2kzg3z7GKc5+iFx6Q2FaZ
	XNAj140NsbW2byDgWC7dHsnFKrfpARlGC4eMVrsJV1wmE9xfLVCrQqrmYhfwNgr/
	tzvdfWoNav4in0IY7C1HTBC8RWU/JY4CQ1PekB1a+2JXPHHpuO0jQ/tBcJkad3pP
	VqRqz6dSryHpS9ADP4Vg+uRqYfXTfVsSV3K/dWXcTKTWd6TpXfTTvkrVKM7LAFCM
	8RMeUg2OJbw3+BunopEoTliX+DWVe9FqXIS/ZGpRjKOaFiozknygmmLTY3zjrdrj
	XwxNUXm/KE9JE8sIiFE/VRJ2kZ5g8p0qtMpESl4Ys2WqNA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muk2p0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:15:33 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so720560eec.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 20:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796876133; x=1797480933; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p/Fd8TeR1zYCoixhUnkZsilYFHq+vItGQj7nw3rkeoQ=;
        b=V/EHD8yxcC3YaxFhwpGp+fsY48iQWAJhvA/ZU7svy4dE3H07F7FE+ny6/tymdB1sP7
         X1hGpZj2eeBjdxU7G1lZ897CL6ILGKgnpmaPBKXNAgRVdkRXAlLaFyWfMSd/Hwvdas/y
         9ipZsybY9FmC9eKLPC5yYfMnLYoeKe2ChMiJvPjPzt4ceiSZS3a7q/qO4qBZo1pnthCW
         FGj4hxOf66+XRbcNrZCNeuP1uMBWftqovsG1dvTHs+QMqwgm6Hr7pF/vI1AxqX1xfP7Q
         2jWoS2MLteMMFfAuC2Ya74hxO+sOq02WXLXR4hQX0/3lTHtHQhbxB7uq88kKSg8ybCn9
         z/0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876133; x=1797480933;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/Fd8TeR1zYCoixhUnkZsilYFHq+vItGQj7nw3rkeoQ=;
        b=vd6CbOazNM90YSZUT9Cluqz2X6fnxQ0y9a6yNcfCWYKYOzUHO04yISxB3YXoBIEYmF
         SchiC480F7dkTklDPCi4D4YcDD4Ng2CRSJWUySDZ3r0Lk6RLcQkOifWsCfoPKqvA74ZZ
         CgyOqITxEjUqDeFVPnmIzZmOk2xYWSHMD+FNwH8j0NmJ8TcuJptBbbRUP2LxVRyuBAJG
         i3FhVKcJot1W0Y/6rJnUEDNfli5CfCajPZlTAgXQZmX8v1cfc3QG+b6uJ086TbETHKzY
         gYKgnU87HK7PCT6V/eYj2maQrumMkiGVwWCZaTBpigqu4QbzWxnhhTFkQFcIBdVwTM9L
         0HVw==
X-Forwarded-Encrypted: i=1; AL+hErGBTtkHUZHk8lZRTSLMJRtS6NxAElqwZemSw80e9MeeS2xRUPVO1YXT28tVZPXYx/+qfCTIYsHzWiVz@vger.kernel.org
X-Gm-Message-State: AB4q+uGL8lJTleq4G+zrCeyuMp5LuO6DcVCddcGjVJ208dxvLfqRKM/V
	cNiE8Yjn4OqEdLccDq4rsxdtEW9P2MX8Git4t2mNB5R9LOjmNFq2w6Zn8LFIToqX0IneDh+KNhB
	qTxt3RX9Uj1pdSN+4WqMNRIxLueynO0ITWCnGhupTMWhU8Hgx3xoDJ9PPuSLcMH8e
X-Gm-Gg: AZFdTZdzHVLmadSBvEOWp46n4XjZF6hbzJ7W610pexDsGaEcw/M9YViyo+DOa4uqKJW
	XucZgutJDRL/CCUd9t9lb3ZcgS+cf8wQXU/ui+XoptCM4YWggUXsfQp4v69cTk6CKibfOs7G1L2
	TqHNp8ME7ICfURg/R+0ZAL5Wlk3IrjTlJRomxgMsc0Rfb4bbF/XuN2rwfxd3ePtj9CPdN7Ai2KJ
	3dKGqV46BKiSYVWfkeRQNQXBVxTnyo+t7hOntF+p3V8dmm/P4H473FImiW1Ok+uVwUt6ab5JLrK
	zv0vfvZG4L881a3mpPaenf/ijrumAWJss/PPNk4b2v49CuzP8boh6bvIk08dQXLUOTZvb5NdWMC
	mTaH/MsDnFn17M3FXXHlUfQRCw0l7S24LEcBWtotzHSbP+oDTjI6pHpUczBmdY1p+3n44wiCtWc
	k5ojgmyyLxIVTImkk=
X-Received: by 2002:a05:7300:2156:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-389ccaae262mr2194812eec.1.1796876132604;
        Wed, 09 Dec 2026 20:15:32 -0800 (PST)
X-Received: by 2002:a05:7300:2156:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-389ccaae262mr2194778eec.1.1796876132157;
        Wed, 09 Dec 2026 20:15:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm12931727eec.20.2026.12.09.20.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:15:31 -0800 (PST)
Date: Thu, 10 Dec 2026 12:15:26 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <axonXupKl0RJrZD6@QCOM-aGQu4IUr3Y>
References: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b1a2765 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=shW6mbnPEG-w9RCEA2UA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: D5nCgXOQrhQu42o4JxAR7gJ8fR8cUOvt
X-Proofpoint-ORIG-GUID: D5nCgXOQrhQu42o4JxAR7gJ8fR8cUOvt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfXwZ5HdpCFk2wN
 44qQYwEywhkgrSb3bxrqeZy5DPbPwXNFQ7CpqX+/jOkiKER68Ib8DGsZ6rFN3rzyRuuPQVN0tF2
 8UOs6i+MZWtQBbkK/9fFus5/9tOTxxU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfX6J9+16QIElP0
 Eky2KRC58rHGgCPK8pUHlL9RWdIA9VDA7ER0oPox2UAlXOVtbhzaok66kjpjqR98zTaUTosK6Da
 m6jxZgdTLIHgTzrXMC6+uv7VSAwUnZloJb7UYXlsRdXIbbCScCPrh8Mz5T1uDoCy18qOQTmModw
 6OpiysyZHOba3W5DKen4Ac20rL0jljm+vzroPQpomjMLsJrKuV6XbUsPv97EMpHav/2G61QSoWY
 oklXJupB1WQrkDhtK4C6F/5peQ1AQ9Z8yyU7dG4gHk3Isv0eH/95YFamg1JJ82w1m1MslfZY7Bq
 URcPozjiMpYIBWhJgTm7tcRsNaa9OhxMPc40VgtUv8DGNZvAXnKryBb33bhDezNua9dXe/dU+8e
 yq1ktLYg9+omyglHBzvFB0Y56mGurFDJ+1CHwwDVhM7Pz75DonVcRIZs8gzvdxIW03Gkbh+Dsbg
 UBFzk9coiY/yfNhTw2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100016

On Thu, Dec 10, 2026 at 11:54:37AM +0800, Shawn Guo wrote:
> This series adds the CoreSight trace topology for the Qualcomm Nord SoC.
> 
> Changes in v6:
> - Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
> - Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
>   board DTS files can disable the NSP2/3 trace path on boards where
>   NSP2/3 are not available.
> - Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Damn! Disregard it as there is still something missing. Sorry!

Shawn
