Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499751;
	b=Oq8lQ3qQe5mNo4OfZ05w1MiJymoyHAq1Gw5sTGNw3aTnUFdVfzgtOJOFmQpp7neQe0h4
	 aYeQyKurjrfBZw/zIVEkyIsZsnWHWAd7mLFkzF3Hs3iA/YQ78BRVmO2BN6vXw3u+m1ENn
	 rmUFSKaWfcSZ6tAZhOaW2X7sIO/OrXU2ZF7HkXY0I5Xg5+CL6mmj359O4ZnzYEd5WRHwM
	 WgAeD8zcW2HOcPWp0tRk8D+v26VnIgLeaPu0CdrQ7VYEn+LK06XOZOBaH2zam85suxFrZ
	 cEBDDvbE1q4lVwCD1ZHmfMaHlFZOjLGO0g6hVB8Zc8rVZCiIUI6wwnRP1Wcjm4N18Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
	b=OuwRPPgCYdJ1gf6d88C/+jznJEuyQADkxJcxBekJYoOYhQuWBzD0vtD9+8jGghiyZ32t
	 KC+ednAzzfDNGEY8WHkr2aBofEa5+nO6qSArNOcSQ4OOUbiFJ+Fe92GV9jl0xh47Td1Cs
	 erVjri1wcSw0e/1FL+4gjIMVxNs4BOykt/pCQoYUCYNoDyJGPjxm+0I8ehAZLputCTZ7T
	 KLwSGhcQ38b2X9H70cahFqE4a/AiSVfeepqTMVcSWQVWLgEbbkLw10s9fVEBm6u4tIZH/
	 LD6FIVHI5ZWtISBC2KbCGmtt5KbY0ihGL3GhuxyaG4DZGf+26wiOU214gFuhb+iPN1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djij5QND;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ar7+jVM/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A652606A331
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A652606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djij5QND;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ar7+jVM/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cYHm3571688
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:29:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=; b=Djij5QNDMK/DwJEY
	BozR9F1XHKmNIrFBNn1sSLZyjkYWTM+hb+9Z7pKXN+2dI28yaX4fdoUjr77gyevZ
	/tzRByy4HOhdaTUlA4cBpJ89jhaV7u9j4xgUCd+Gruhp6Qm/LV8mwvQarjdda0Qo
	YHbF/ucfKlP3pg+0CuLDVf768Rs2w86wuCnDDWxoQQ8LNuZ2P0a6QJC7Q5f/Ws0I
	vT6eysl70PadRAip08Tf1fb3SvQawqxTQh+Fl7+W+nzmm8eT2SIOCP+JvjPdXQt4
	T+0xmG32tjiyFUJM8lfgN1u7zrdiBBC3G0YUI2/4BtK0a3/j1kWq4tJCGG+7UUfA
	X3vYsQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cb699-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:29:09 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1e7e3d078so5472615ad.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499748; x=1798104548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
        b=Ar7+jVM/h0uF/5ht+YvlfrHD/mdUiUhOcSEjvcfiqyeyvhiWZzCOSYX8FBNncoBeu0
         DZBZT7DbXGvLpy+ioTSqXYCwbwTnSHp9xVDSTJvMC4mzfppVPt/WgiTdzT2JUTTaGbig
         nYUvIMK/zLu6xO9nExJX/CbnEbS5d6R8dWwy5dYWLzUocD9VJPAuifoqhkq7lB2i9W0u
         vPHAnfcTdHzwRvCSFY3eJn+PofjBDJ69sZe2iCugvRODwRJi1XcFaa7AwVn+gp7fpGsZ
         iOi9RnEoH86r0Z5gWyZdPEDu9qO2rp9Wnmm23gYl4rFGANg8G5po+UJ9KbZ2DYR9ocdw
         uiyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499748; x=1798104548;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
        b=svL2BmInGbYv9lbQ//nNTsRLRny9X8UdHIrzr4yrAta9XOYuHKXil1A6wxNRF+6wV6
         HLwpQHb/l/r6WclB24s58nsLAAFX+F8zkwHBQioMjf2iiyDyqvm5N/V7ly/orxiLV22o
         nIorMOO1ruDp507Zsh1mrzUXEYYB+INMlk19t6UjJay3zMi61p5gocVrzVO0G7dpf5B1
         fNnXRXPaKmzzf+FXeM96AwDLUMCrMd4TCELNJ6LPzZf57VjXj/qYExirFWtVIcVxre+l
         dHkdr7TJg0DzxCZnBZmF8Rl65Obo0Ry/vj4kCUL5hO5B8Zkede7OhZ4ymb4QSOJeRNII
         Y1dA==
X-Forwarded-Encrypted: i=1; AL+hErE0wQRKWZ0ERQZMDks7News6W5JIFB61oSQmsTYdEJYWp8G1tvRyulHZKNlxRg4BJW6ZXQ+KoP4pZSy@vger.kernel.org
X-Gm-Message-State: AB4q+uGSULBz0+DkVGrmGsElwnbrRcc3BRRV5wYRcuRLjrg+eZcTunOF
	kE0tTsrIpAyudXefaGVvTUlKrUi+mbY//enckKBrE8ZsEVqbScii6nA/UqbQhvZNVna8wuC99Uj
	YP50L7jQSEJdn5O3w0Au22Xqg0q7uOihY4FfskMBWEiawylDrL9damMOEXkhkWMcu
X-Gm-Gg: AZFdTZdN8/ozCxt4rZSaLV1tu1LI5iHiX4WfYo0MRKnnIpiEIqQHlus5cZfkN2xJFI6
	yIbam61RW5j/lD0F1JWuihH0kX/rTl9LafhGBcfuUMO263k3Koc2t/8ZFAfMsLhtke+7myIS3ag
	pdDIAkPZOPOMBclyYpVscRrte2xXBYes4rBZzkD5nNRFdFT3PJvLRFzX2bdoS3+FB4OQuC64j3I
	oV7VPZVk3ARQWEba9q1K/QYuVzkgHEXmox7GGmY+YO02FczovcEQXD8h00s2HfIWRsFI/LYc021
	o7k3fNkz/ctzfovQLADBCX/rcm4c2eGF8N7QgwYv8vDXJ4YoswJic5CXcqz/jkduRFXWazgDX80
	A/UGwVota6UJYHH0om/s5h2hYq7g10lv8OPyxNXJgiywA8375bHoSHGIkAyLLT97laT8AQ1C9Kh
	WZd23L647KbyAruJA8187nUBTDozhvWrNrtM8=
X-Received: by 2002:a17:902:e80b:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f5488e2075mr13739385ad.4.1797499748109;
        Thu, 17 Dec 2026 01:29:08 -0800 (PST)
X-Received: by 2002:a17:902:e80b:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f5488e2075mr13739055ad.4.1797499747566;
        Thu, 17 Dec 2026 01:29:07 -0800 (PST)
Received: from [10.133.33.120] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2928esm68842535ad.12.2026.12.17.01.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:29:07 -0800 (PST)
Message-ID: <fcb9bc58-e7c3-4221-85d8-7fa5d58b6868@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:29:00 +0800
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
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: "ping.li" <leeonion.muyu@gmail.com>, Ben Horgan <ben.horgan@arm.com>
Cc: James Morse <james.morse@arm.com>,
        Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
 <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
 <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
 <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
 <20261216121454.1333864-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261216121454.1333864-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Gu4MIHFNuCumboPfZWBjSgelgHWLmxya
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23ab65 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=_dSDoiK6od0spnLLy_cA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfXwXrad5LaHd/4
 hNXXUv+n2J06cpSXCnV7G5bzNjgIJo6g//jtQzANmfXPQvxRtKnsMdkx05rIqX2IkFzEd40TTwF
 0RcOaahvdRnpOWP0S++/1GfnFsQqPTM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX3U3GcdAJXr4x
 Th8o9k7WJFeiH/wryFIcT8QuydeNzj7xRo5+i/UUjmR4N7W57Jk9mLCoifTS/vW7rCaIU8GZIvu
 9G1eMnMssNwAiFJlXGrLYL/N+uU9DOQLir+ArjZP4lQ8Mzi79YNsWpSPL6oyTvYHEHDrku3vuH8
 WTLlQrYEk+xx7R5RtLZsak0/B416jdhitikNAk/0LCf+glRVe+h25y3BZdgbz9O+xmenF/bZOFJ
 0pqgZl4wE4N6Q8wqQAgk2NNtjP9ersYw5WNot37eL4EneIbj+oqITBy3Bd6ZWp56gpIjZi7w+cT
 2yA6zhXSgsREe1QbaRpu5u9FQ/hYO8jMuCjGZKQHozkZc53sFZjcb7OBvAuLzJ3TQdLWLKeRFLt
 iJ2dGNP2t+v4Ar8dGAu7IMXMgJUz/SuIhoDYEeoe4nySC0IelV/hWJwNwfDu7Tnd3DuUtj3bRsD
 19ACN450H9K+hmVQNeA==
X-Proofpoint-ORIG-GUID: Gu4MIHFNuCumboPfZWBjSgelgHWLmxya
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037



On 12/16/2026 8:14 PM, ping.li wrote:
> From: Ping Li <leeonion.muyu@gmail.com>
> 
> Hi Ben,
> 
> On 16/12/2026 11:26, Ben Horgan wrote:
>> It would be good if there is one. I expect it's still at the
>> experimenting on fpgas stage though. I am not going to impose any
>> extra prerequisites for new DT bindings over what is imposed by the
>> DT maintainers but I was under the impression that fpga wouldn't
>> count as a real user. Please let me know if I've interpreted the
>> situation correctly or not.
> 
> On the board DTS: providing the complete DTS file and merging it into
> the community may be a bit difficult - it needs internal discussion
> and will take some time. That is why I initially shared only the key
> part of the DDR MSC node, which can be made public directly.
> 
> Yes, we are currently at the FPGA stage. We plan to base our
> subsequent production kernel on the 2026 LTS kernel, which is also why
> I am pushing some of the MPAM features our platform needs towards
> master. If some patches are still under discussion when the chip comes
> back, for example the device tree series support, we would have to
> cherry-pick them from the community first for feature completeness.
> But patches that have not entered master cannot have their quality
> fully guaranteed, and that is not what we would like to see.
> 
> Actually, I initially assumed the DDR MSC would be a very common case:
> after all, MPAM was introduced in Armv8.4 (as an optional feature),
> and it is drawn in the MPAM specification's diagrams.
> 

Hi Ben, Ping, Rob

Thanks, Ping, for sharing the DTS excerpt and clarifying that the
testing was done on the FPGA prototype.

Hi Rob, is that enough to support the memory-controller MSC binding,
or should I defer it until a platform DTS can be submitted?


> Thanks,
> Ping

-- 
Thx and BRs,
Yin

