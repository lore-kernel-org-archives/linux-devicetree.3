Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176596;
	b=oA3tKynwZ3Q2+5TjzrWZBLQvMx3nhh/a8eBKktQ60Ex8VkmsKKmdY/9q90eC/eIQvQQu
	 2sxhpz6YLlz07++e645uuRTCGAXQFmHWJUjd9w3aY3vr2Truy/kLT0ByQDEkYIe6RdkE/
	 9tyFchNTHvFS4KLNWvJBQIk8FKuZGcLAEGyQu7Gd/WTZvTD7rciBvD2hKe3ySnrslwXT6
	 /c+hU7/HfmV5Ff+bPFRLb+8OW7w9zyL990DKOlqoMzhQG5t5PPhadJBPE9/EDEsTfbfbW
	 l1T3dBN9hTB9wbJh7DYhmUIub6idvTbFVHtOhUMLYcEhSOk5oGRScfmKkXzbXbhh6Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
	b=EsRlH43R8MxqAx3h2IS8tXV+NwGEkUPhftRQE/jaYdOSqDKku3Q7bfvidHcZAv1L5A1n
	 BT14AkM7a48JPdFgw2UEtfC4T/6xwH34RuZ1dG+C/psxo5lKY6/eeDv7mJOnDVEahlgKR
	 3xMW8lOaLVZKFaVEGp4S9qizLyHeN2eF6VndLiDd35CjtXwoNpEeL3G2UJKgPMv87k3+Y
	 o3sw1m2KuUc/tDnhEwblk6MN83OfphWNfERWUGADP0+MlTtOjHBgo1K2wFXMpFtlPk7vP
	 xcjH0zNCYrftgckpjONZVe7LYxfVxxATizxUhrbdtWcTsL5obMTWlKeyBvW9Lxeadgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GuqCfgHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki1HyZwC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763DA606A31F
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 05:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GuqCfgHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki1HyZwC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41V7i418456
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 05:29:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=; b=Gu
	qCfgHz1DnajqOLCo5oBM4nDA7RsZUJYBbnmlclsVopeS1zAcza7A0h0ZZl7Kqk78
	na9LRk2LaMyczbATnaKFhfO8Eor2uQiUDRLC2d5RRKIW7xNSv4Vib+72hWyNwBtl
	uRoyMNGQbtBOiAV2bhDj5Rp7puSYbsYGE397sRgjYtCzR9ii+LIuGU8JOQ249Drj
	qGuqlKnTjSdZ98HHGguYBcsYh92xcxiunFCQi1T6OcAaRsdZu+f3IJOa9VTR3px8
	WiFahqXslcPaoldCjXdTPMBWjhrs7Sm8YE0ybloqxq03l8nHHu5aoFtY0KuUNQMU
	3C44ylp2MXAT667DXQ8Q==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndjg6n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 05:29:54 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b9131a483aso48025047b3.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 21:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798176594; x=1798781394; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
        b=ki1HyZwCwTxvQD5wl9wois+1AvlqvcbyVVRRsd0GG+dlJz2AV0kpd/6Yh3uVEZ3/T4
         FtntRrgIUexyphw0c9wOUzPABM9jvWQoVQ8P2uy4KtJEcu9bqGZgu71T/v+X1xnMx0sH
         DejJVXdzQQpGia+T/WX5RQ4Pj7iEdR1L7hWUY34Q5zGrZcJp+eE9y30+ldE+YAOJUt41
         5CLw8B/D4dXBiNcq9s1jrR/6gp5ZyuUn63BKk6bAaj63bhCHRugeyBlg16RUoC5Y7/Ux
         8Dj9Kwk394SGjwcHiKv4TAxEEr74j92VasXpL2l9P4WgaipMtlZ/RgtDx32o2NElX782
         KOWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176594; x=1798781394;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
        b=g6oplimrfwmkRbopg+lsZ9kjv8CFqssrmL1sKbACqdLtjmZT1quhuLwjeGHue8Rw6x
         sGouSDH5k34+Iq1oGEjLMIdlvIgmIge2s5d2TJLOI4Jo64ga7X8Zz2f9PaNv7hEGV2dE
         gX+uV88wk2ptk6chQZNf8WgEcjyasGe1zzBXxs+1i/LF+11X5gL7mdKkay5KSgeqrTFn
         Z0MGcgaNwpvXebmy7VFqYRNYLsmyzF9U0rhVgyD7OYUmPqqWATvdaw48Vw+YE3J7WMDp
         HLUEjOU9rh95n/ut3+T4cQ8IsVtZAc7SgUXLvcpIrzcXB1KEv2faoQ+SM4Hz4PThBEtI
         Y7sA==
X-Forwarded-Encrypted: i=1; AL+hErEqNq1dJwNRg/D25/Q1lTCbU2gXfnd7mlNZahugdf/jTrA3HNIIE0EqVrpQbfq+5M8mDo0v7zcK2vfZ@vger.kernel.org
X-Gm-Message-State: AB4q+uH++iRZ4/OibLPwQDM/+19Y2EyfZ7+8LUD8cAran46FCBb5GPgk
	0VO3iOpxXxHW4X+pbVw0J2dOG7mpOuWm4LrfIjQVv6LIAa1SV6HMtY0nXQBz7nIP7IiTurBb4Fu
	gze/lwTo3fr/nKLeUkSJDymDZe/jdjRWvGHzzabEjgKjTG9a+UtgB0a3C6vEhbteY
X-Gm-Gg: AZFdTZe+KBWPhMuHeGEAGjcGJ3BNMvXH7v9W+lRzCpdw37/jBMIsviB6Gawt3dYNijp
	D0Z1WApx8pmdNbBC6om8+0ML6m4+2/SW9u3YkvSdoYTpvFOm3+ycqLYP2O5vwjwuQ9vcd5pgAZ7
	nqx7AdtcIw85HkKDX6ZqTE+pWhtVuxAybtqPWGY83ic1FKSyzwZt1Lc+0+6/QHdyaPXczklVjaa
	GOSNqNe9R3XGySL8RQT6bo2d4bq6aJ25kKa7odN1Qx8b0F8qB1e+MxmSgmZbjh/a5z93NYGYfGa
	RkTEnbdkojMc/9gxtUIljiGcEEAYbE/2qYygbSImh3vuBabj7tXuuPxiU8/Pf/cF3NIK7ZIhzuB
	EYsj/B5yx7cV77y1GXSAxzOdJM7xrn/g/3vAty1T7DGu2O8eWr7wTa8uNnR7oeWZAe23b4sVb6/
	vzGETKWAv4BHISTD5r/p7n+NqSNJiRpfDdur8sGudc6EvKvtb2I3sAeKo=
X-Received: by 2002:a05:690e:12cd:b0:682:418:4207 with SMTP id 956f58d0204a3-6820eb44feemr4095913d50.51.1798176593643;
        Thu, 24 Dec 2026 21:29:53 -0800 (PST)
X-Received: by 2002:a05:690e:12cd:b0:682:418:4207 with SMTP id 956f58d0204a3-6820eb44feemr4095898d50.51.1798176593046;
        Thu, 24 Dec 2026 21:29:53 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681ee1bb648sm7097036d50.12.2026.12.24.21.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:29:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com> <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 00:29:49 -0500
Message-ID: <179817658984.88008.7536500238491000394@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyMSBTYWx0ZWRfX2bQjjVOD4Vq6
 KDvPfNuABAKjxh0Uz2a7fh0pYJTLxDHeA9tZjx/hvV4l+Z4VF51+m6nHoJ38FOwM9UKs8J/MPQb
 6g6lDpc3oBcTGG5y170MSS0QUjvKTyc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyMSBTYWx0ZWRfX8SmAl5M076st
 kZuMxw2XZEv8Y6z9af9jjw8KQrT3fKhMljFkpiuJ7ZDNklNvgl32350B40FW+F2RcEM+ER/6zU1
 jl9WEAgvc0yS7kyX5w5chUUT3PWfeh/QUgaKVAexwSIJL2z6jp+ZFXORmxvGAGeEIaRtLISS6Je
 CyaPdld5VIUWEscOSKhKrObXBpFDxvGdTSJvK1DLbo7FIK4InFGOgYEYJSeGta+cr2OeA+NuF3Z
 q1xLdXrEaYZq8CgPMTE+a8pcDsoYiVDbC3vTYbzcWK4D/aNt8KhytRStnJJtcB7Ei0nQQq9Ikql
 BIGcnxFg3jyfFMdZa0BMm9g7yaeCeuRVa7UbucmH+ivuU/FoA+tMrirSF3JK4c32flFbS67EMpJ
 SVgRHV1SVCKLaIyxdRmeuzaqjXp66X7/AFfS/NkTlKSdQ+hmjDxF53HIILYhxOF4mkVL/rE/Ue7
 XP3i6De7WwzeFXhME6A==
X-Proofpoint-GUID: RvpfkCLF5n6qCJutZUwL5cBX9oPNh-Rd
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2dff52 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=fR5yhG-y66bDnAyuGj4A:9 a=MFSWADHSvvjO3QEy5MdX:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-ORIG-GUID: RvpfkCLF5n6qCJutZUwL5cBX9oPNh-Rd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250021
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 15, 2026 at 07:00:41PM +0530, Akhil P Oommen wrote:
> [...]
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.

Without this the Maili MTP shuts down under GPU load [1], with it the
GPU throttles and the board stays up [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

[1] https://lava.infra.foundries.io/scheduler/job/749763#L24303
[2] https://lava.infra.foundries.io/scheduler/job/750723#L2885
