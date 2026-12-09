Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797438;
	b=kIYdqxzSrsow3TYy1odszOcJPCuoy4YalKXqCNz76fi4abZ7EinPMip2oEJAcgMCPT0P
	 qGl6+hd9VAx/a2O4EQ7xG9b1pFkqxEDWkMkOXnEgAfZycg/vDdD8H+D4FVSLxrn99mh94
	 1f3zwaYRNGYVO2NlLErRnTce09IddrQ/X/bF7rOTWiwewcO+OgAdtkzJUcostkVSgRZIl
	 PSqCiDefo6hrxygxYHvSRju53X3qSO87rZTv0g1UO75I3HCA4x29htcd1yT8sF63RPsSx
	 ARjonGOYwYP0jNoe9GsEkyti3L5JwGMmQ+8DZ7W8Uxora+typuoEeQ/LZwgWbe0IHjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0lZdKtQFMbpz2+NnKJ/VQgO3Ww7kJosIjdeM9NacrTk=;
	b=dbLalxUOAvVJsRlNX6c71ZhTW/qIUlHzT3SdCyE09jByBlSxjyfYS2SaDPw+1aIKLHbU
	 0RClu64nRUODO4/h468t5tAGQ6+963BlJqikCGJLALYoQNuGteRgINkvm94+cNZamx0Yy
	 vLEtqh9869ZBlD3/t4mzGPwFBWHVE8ySLExT0gHEdj9lvpSkHJaSQvlxt/PRG/Z4Q8Yfu
	 HWNvyleF/SLyx01x19s5oQhIBABajp5+VMLOZ18I5mlvWq6ypLip1bOg1ivpx/XRUw7oi
	 g0r9Zbi1j390sIl1fGe0uIbSplO64PRXILE4o863R+juBKHpxpvB6aMGA9wpXN7jlVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K/sce8gj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaJLOuz1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948AD606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K/sce8gj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaJLOuz1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xvQ13945464
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 06:23:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=0lZdKtQFMbpz2+NnKJ/VQgO3
	Ww7kJosIjdeM9NacrTk=; b=K/sce8gjDI815vTRLTmfFKMlNqYw7chZSdEw8rUf
	az2x/gT6OiG7CwmxJ1uV7gQpkvrNz1t4B3eVK1wkqluF9Y4q/K6THQxVjK16AOQO
	uHxbgydvtTWgRWnpj6lwEsNdthgnKATfD3qWF96OGvSXhPr3m/SmuZonYSQjJ/vP
	9M4ML3PrsKUt9hI0YNHBvbWlqw7GieA8v/4dLeptSv7FvOtnTnH5linfUBR+ioFZ
	JXztJJKavk6njxiAv2FAedn/AHI6Nd5GuKFhU8i0em5LpyTNHQiemSKC0PhcE1bE
	pSYbQxgok6HnXkHQBuhvWNKe5hefy/4gWp3r+l2Tqc4Miw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmrtnb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:23:56 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so411439a91.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 22:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796797436; x=1797402236; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0lZdKtQFMbpz2+NnKJ/VQgO3Ww7kJosIjdeM9NacrTk=;
        b=NaJLOuz17sTYJYjaayz9XaCh/5lSktyWTf0AV+paJ7G1bGUqNt+cdmq0gq6RusEjaU
         1/TEXRZoGqQdFtDXBmmIfNwGF5zw1cXVBlThiFTqaOmh9gNQ72GS9hoFYYslFr+yUNwf
         o/vbHHyxsodjx9mXuqCPTZJrtguatBQbWSjidpEmaRzns//ADLbY27nQr2weQZASXvTP
         ESASDrq1v5feAJTvuXljTuYqRMhwwFXafcNTPpxduOLdvXij25FPQlzWUV9G05GYeuFT
         9Te33easipnxzdKwflTLDV7cPgpTN7PbL8dnVtmnT9uLsLBw7KTli8sQ16tpJvaMh3yv
         9v2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797436; x=1797402236;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0lZdKtQFMbpz2+NnKJ/VQgO3Ww7kJosIjdeM9NacrTk=;
        b=0vIYNCc3OKWCNIZuvsvWXcqbxZy3ZPyPSplCyDGP8vkmTOf21/+B+E2RgGMC9YVAal
         kCfDKNVMu3ypDiw1t+AoV/NNG+a9ipWDLQxLMmaQ9D2W8neGO+CUbANgtYsJYf0d3xWb
         xPo/mMyiXJzIEKQzV+La7IXylp9Go4AQKMwThJ5tx19oTtw8oBYuxdY+M0kmrybQ20fG
         haso/6vGOi6/nO6/kCI17QdU3s5hflysV839fwy3fGAo6/5XVHXh4B+LrfE/G4nWccXx
         pzqCx0PFCOx6XUDBOpHMRievx+IFIebY6CV98AdoylkU/mPPcG8ClB88ffpOMXY0rZ+M
         RCAQ==
X-Forwarded-Encrypted: i=1; AL+hErE1CpHBBPwA2Vh0lNynTjV6FDEYPAzID+UzjILSLHFbMVg66C4I3DGjzUlGJmJmnsE5f5KYYXIe4tg3@vger.kernel.org
X-Gm-Message-State: AB4q+uFhE52XmBY6kvk7tdpWTYnbQ89LZbTW+GSYY0a6hCDLAZLPhPQJ
	acs+HdDN55WNGczVizNlbtYEaQvyMYipT4meeZXJ0MVxjW4s76OXLUGuhB8xhR+ObMQyWbVwVWv
	oiSp0CTBOxLLdBDmV7RX6klbHbX75WyQCZ8SY0A+Vwl0Yng5d9nozhR0OHZ4y0jBs
X-Gm-Gg: AZFdTZdDc1n6ZhQO1148TMijU4cdPs0uzB78CKmOlf7hVwym59rQVrKUCoNNBuv3357
	UQDUtBq6k7nnawliF0iWTZ3szUiEACUcso3LNtXDUP1/oRB9e/nMa8p7iC9twAfh5aDA5vVuQ9n
	9e+OuntJINCA9V/yDA4oKLlOBXvq6XDNpY2rMxSTFrEAXV1XEWNcDSkTrDGtFTTWWBduAHdU8+s
	YO9mLnsA5mketa5a+Uh1uHZppI63z9HLSJZeVvZDuTu62E6tokpCabEXDzl6V/LcE+sYJ+Az2gu
	q1wBXTVzKLaYVFybypx1ilOLY9OwZw95n/BIrKufOyC+qVhBHYbXmSY8G7Go0aLiZpAIEn2TMkA
	byY1HfPtNV5lk834tNRMEKhuKbMoBMAKJkqnaVvUIWgiv5SqyKr5ePL/C0fX5o68B3N69VXQzVQ
	LZSFexwnDl327rBQ==
X-Received: by 2002:a17:90b:520e:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b86f855ce8mr2115451a91.63.1796797436080;
        Tue, 08 Dec 2026 22:23:56 -0800 (PST)
X-Received: by 2002:a17:90b:520e:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b86f855ce8mr2115430a91.63.1796797435598;
        Tue, 08 Dec 2026 22:23:55 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0db16sm591086a91.5.2026.12.08.22.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:23:55 -0800 (PST)
Date: Wed, 9 Dec 2026 14:23:49 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v3 0/5] arm64: dts: qcom: Add audio support for
 Nord platform
Message-ID: <axjz9SBBLP5K-dM1@QCOM-aGQu4IUr3Y>
References: <20261111073121.3707030-1-shengchao.guo@oss.qualcomm.com>
 <179642032024.1328189.5485563339807586111.b4-ty@b4>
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
In-Reply-To: <179642032024.1328189.5485563339807586111.b4-ty@b4>
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b18f3fc cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_W1voHBk4ivFROduugwA:9 a=CjuIK1q_8ugA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: AlgtTaTtA3Tx4ceWeENzJx3H6iYTHcpZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX5dKBCALIwleN
 tza0yydHFSJqCN+Yyr3VgI3aCWnxzSfzxgoOVBEiHa6Gi3cMm5RVJ1ampsLd9mWpkLcwWs690cO
 NZui8JOlAhqrHvuLsMLJv1OW6IGf9CY=
X-Proofpoint-GUID: AlgtTaTtA3Tx4ceWeENzJx3H6iYTHcpZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX16UxU66lmHb+
 FfeMfoVkMXFvmUPcegMgBeFDLg2/pks7NCAftcbbStikdyDciTxEb1XMr6oDN5BOuJy3DFUMZz1
 5vpsu6nVHLr6ydKyudWHASi+PLGB8dXUnphfZyT9xYhql7zHnx8NtKei76ktQzDb6Ywq6xHswfx
 rO/hsfVIFBwnjVW/f7JALE/IIohM023Fb4amBZ62NK3ESSfd+R05cPHLYpIgK0ixXqRSBHmHyYz
 0FDoSR8uJSubUK0NKS1MGci+yJmQnudX6hwv/dcHpq6fSgpEbSCWjFa5EO0CiIi35fv0Suy2BV4
 EBcJvKUbQVp31E88IMbFmHLREW9XW4PANLRPWzM9H2CzjTBzT7oicrz5n/nxLE/gofjjncOxpU8
 46RFlF1O6NskxJQ3F2ic+bF1m0WdA9wQcOeesKqsvwWRqYstkeQ0T+kWkqn8mslIMOjrU3NML/S
 q1tZblNiGQ74weTosZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090022

On Fri, Dec 04, 2026 at 03:39:53PM -0600, Bjorn Andersson wrote:
> 
> On Wed, 11 Nov 2026 15:31:16 +0800, Shawn Guo wrote:
> > This series enables audio playback and capture on the Nord RRD and
> > Nord Ride (nord-ride-embedded) boards.
> > 
> > Changes in v3:
> > - Rebase on next-20261110
> > - Drop RFC tag as dependencies are cleared
> > - pd-mapper: Add adsp2 root PD (instance 124)
> > - pd-mapper: Add missing NULL terminator to nord_domains[]
> > - pd-mapper: Explain ADSP root PD and shared CDSP root PD in commit
> >   message (Konrad, Bjorn)
> > - gpr: s/nord/Nord/ in commit message (Abel)
> > - ride-embedded: Add missing space in vcc-supply (Konrad)
> > - Link to v2: https://lore.kernel.org/all/20261021073633.2163128-1-shengchao.guo@oss.qualcomm.com/
> > 
> > [...]
> 
> Applied, thanks!
> 
> [2/5] arm64: dts: qcom: nord: Add gpr node
>       commit: b8a7c8c8d80b4ced0b5bfb908125f8dd4f3cc749
> [3/5] arm64: dts: qcom: nord-embedded: Raise i2c18 pad drive strength
>       commit: 16769b10934b091529c15c8157f30c79e88f0017
> [4/5] arm64: dts: qcom: nord-ride-embedded: Add sound support
>       commit: df7d97ce02430e3bafe2b6a2bf5c214de22e5859
> [5/5] arm64: dts: qcom: nord-rrd: Add sound support
>       (no commit info)

Hi Bjorn,

It seems that patch 5/5 didn't get applied. Could you have a check?

Shawn
