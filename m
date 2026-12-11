Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002192;
	b=vazK850XpZl638CTuheasiPePNLon3FHFlsWeqm1uaB133THsRpIVe6MXSCaHdbySQub
	 DOb7KR+MuqLDpcfblgt7VIDH4eG57RMUcCr167Ll1sj1As5OZem72yOFoMEVKKaWdkrrG
	 g0r2yD1IzBsOCuY7W3OKhRAwU62v77+eUcoaKlBThsxbATEMrLb8QUBGhFzupQGQPZJpq
	 aVZTjP2OsT6AYhd8cEbbCXjLBx4b88CwmihfvJQdleICeHuZxLJ9cculOQV64giEGlrJk
	 eQrp1e2mws7FBeDILN+enOypOC7d7NQAdE/l7QtDJPs789QqSXaoJ5QrCz8Yj5bDV4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A1d4sXTrDXE0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=;
	b=yi5nrNp2wklr8JHs02Zd+qOClZuDQa64m1XmlqKdYa7EECS7cF2eOn3skRc9bdFB4QTq
	 DzblUTUv/j0HjFQGm7qYamTYypGN43HDPnu018Wbj428HrmDveK2XWPQOZKEI0+WEG2wK
	 J+4UzkA+MtX5hd/+Yqjpl9RFLeEQANAvRvUUelhR1PtznjDBL/KFQRw4TaW5dhF4XJilZ
	 DxGYgSgee5vUY7mTx6+GecTtjL62XsihdFDEtMUyVE/5LfbsMp53Du79KJwS2Px+J1P8U
	 H1rPQSIqNlNNuZx85skxFNdTxwHqSJ3ebCDRINJsXmohAUVHcf8FQ7LVCEqabegwT2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEU6q58L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B0YoImyw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED5D606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEU6q58L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B0YoImyw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvHT9946314
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=A1d4sXTrDXE
	0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=; b=XEU6q58LalkrOiY7Qe8iys3UyD/
	b1UzPsE8iFn8ih8dDoxbti/DeHLwC1QzFGsO1UCDkDPkfRbeo3ckCaZceOh/Vhm1
	RJNeJXCI+ueCY2CnWnAkNjdSDGMwuDKRzeVb5L+6snusrUmQm5/T2d4hspeADGUe
	ZA/4TKG+pXSGCz4Z1SkVGB63L1mHJSiIjX5GfFO2upKjQiDlCvtJRYyZlnwoZtNx
	BjUmDWXBtzffxzB3yG9JgSSROs7b0sKxgHaBTeZAYrAZAgSSvhrj0A89sXeglvT0
	fuKY7Kks0wLLHM8wSE1vqovf9VEhpWvNwRGknmCT9yXoqsNFumw4SugfG7g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8htcj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:16:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so920849a91.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002190; x=1797606990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1d4sXTrDXE0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=;
        b=B0YoImyw6L9j12CUYn0pAGE3FVSvLRpyyGDCpD7uIjFfq/BZxo8ebJdnJahx+09ASO
         7WezYFPEleTX8sShfZ85QF4OX7IT07wkm8qA2wVZq86jl7DO51wcG3fQnYL41SEHzfVY
         PCi0Hsr2YVr2s0qas2qbiRpWPMUVN4Hj0r/OGiqxJwE0yoDKTj8RPHkQMrTPf/B6O5Tu
         Q75cItPBPO/4zraSsDE82nVvytRi5wisr80Q8zx2eMt9g7WFkWRzcXoOHVgKzp4SnHoH
         8niixzXRDJBrVvmZh1/F55r41R+jV3/THS5L/LEkmYRgQFGrCA/xKffmQFM4BkGnYgZh
         iIhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002190; x=1797606990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1d4sXTrDXE0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=;
        b=IQH+Jh68/2tRRighimeJP3GiDN0E/VjdRrO92LKp9VPxRd5MfgJ7ebbfP3JJpbi8CV
         eJQ4UtPtDS/JJkwkQ2EBp/hvUOTuXZ1Pdi49zW0muP9fIAkI8vJJw6OtpPEixDXvvjSv
         7qnzg2QOx/7kXmrjjFdqprtJCO0py2r4Rq32Ol3+cJQoFEGrwCSipb+BmJfmHgzBUHQH
         YDB2D6nAfcpv1YvKjOauMakv5O87gzZkhTJf+3DVRgkGqE6HHdPIf8jU/ZFwbUymn6QN
         Wd2wpu8ebPIkSi2DRHpDd0fpDJMZfsv3uOmmdJgR5n4e2TLn7rsOPqrpfGE1Wd8Rj+k2
         dtTQ==
X-Forwarded-Encrypted: i=1; AL+hErErdvsuyJURlDwrrmX0/oBQBQWTIwEvdtsoAZ3N0EXs4tgPFROSUpAZzId4FROJ2QMjTT4EKRHPrVra@vger.kernel.org
X-Gm-Message-State: AB4q+uH/cwT1OdPbrzcToG4hay+wsk8vXc5yuLfkSIo9EMCzGADJ0y/P
	T53z53AkLkSDubv4861tzy1wbUbrRV7btwldnFnVKvOyHVLmIiMInIPNy38mgtQVPlQIJY+YSDK
	a01f666Epl4mwXi4UuSb575SuQxU0c8jteFXy/MPk+/7lqoe3eJf6tKoPjg1239B7
X-Gm-Gg: AZFdTZeAJSlIvWGXHE73IGwz/4eQlyCIiGjIey38Nmr+BAXxIeqLlTwli08i5OocIOQ
	MhM8lFiuGYpD8oxCUkGeOYxubhoYcL4zMHnMK8hf8c4s+6auPcvEjktiVfA85hwlzMvRRz1DEOS
	ShWt9VzrekgJtiHck6Q38ZUPjT+ScmxuIzzvnHHRxkXSyFx/ewIPVmrnq5cpKzWNJJxi59VNIo2
	nkwxlI3RDYh02SMH9swcWZXStZOp65l1eiJ5PS7O8TbIDEbViCjAb2T79ZcJ4/+eLemtIECDt4z
	Fqjb8IVBzU8YXT1NW0hz3bEsGgvEaJiGNMXFzqUXPB4rXB3PS/eq5U3pBYljiQNVE67LDjpcgex
	KVoO+Ju0vWAm5D5ie/SQvQVk+wZGXubZZVW4WODL1jprbcMoBNtrBbgf6i1tk2r1AOEBJXslWyp
	tpOvkMWOt4EFWOomXpaVfNRr2INY6E6tLgMb7TfuUUz0VRDJL5835iGL+7
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr2745481a91.57.1797002190119;
        Fri, 11 Dec 2026 07:16:30 -0800 (PST)
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr2745449a91.57.1797002189577;
        Fri, 11 Dec 2026 07:16:29 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm4345638a91.9.2026.12.11.07.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:16:29 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: iommu: Add Seca SMMU compatible
Date: Fri, 11 Dec 2026 20:46:24 +0530
Message-ID: <20261211151624.1275021-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <27f6e560a71f770078ef26137207905870c6ce58.1795517644.git.yadu.mg@oss.qualcomm.com>
References: <27f6e560a71f770078ef26137207905870c6ce58.1795517644.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX4xUho2B+YSUx
 iw/nKyrym9hk5BxcRXRvFhAjJSLyobNMPrhc7V9Rvg51OWR/aOqpOGj4Yzh2j2DCmiQ5QWYO8lV
 I5ZBw0Ra8a3atj9OaDD/YFEeWl2Xf2UIBw/h2RQ+zIoscmaFn81OJzU3lfqIRSOcj9zLVkeQbJA
 vRx+6Qy8fwnveEdIIRe/c+I+WlwBcIdiho5W2/rAGFBEeVOlKLBwKuu7wexLh5GrlcDeGLAMOrx
 nMOXbnyFweiLqqIfGsDoNu6cUdx7SgIBfko4POt7i0YmmO8Ebo9E8KPSMeMOwS+M+7VaGQ+i/yz
 BHWsZk/g1E0KgV9dCBRkygsMVO6EAa9BHBX2On3feqqbwtOD7DVYv9xecZlSPyJ3mhSWLfjIkZj
 KCvlTXX+YQ62gqS/lw5j8/OcpX7gsBV3boQDIczhiYcYAiP7utIKKGT2XUlvcCATWZwV7+wi05q
 WzxThWlgiqMqwXePDyA==
X-Proofpoint-ORIG-GUID: ZPvfXiUVYX3RtsTmc68gSggULxi-zujc
X-Proofpoint-GUID: ZPvfXiUVYX3RtsTmc68gSggULxi-zujc
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c13ce cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=oAwfCX5uQv-oFphl1coA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX4D7m65An07DZ
 UIJqYa70xMn6Sd0r/jxHGafz6WoFtRLH3TIUfxxpCmIrdfL+2DZTkw/EKx3hfzWWWFTR6TM/EmR
 lpfvR5Vt7IBkhj1J/jkfdvQO9fWf/74=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110060

Superseded by v2, please drop this one:
https://lore.kernel.org/r/b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com

Yadu
