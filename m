Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735559;
	b=I5kxxv5uHZ+oIux+Ben1uqtGGzNl//L0lmsRjjZTl5aZKsnnwWlB53/kBiO9h88RTGVR
	 2RTCu28EdOx8S8nnb6V0F/Q0kK0KRFcdWINhv9gsbuwjO511WPS1LC3NR3QNlarT+ZWi7
	 XOBzoQgqWKqacoZ1E8v2vz3/JhEUhebX4g+NVs1BXXiWrBKRAPFevGKKf+e3eAk1AMlJG
	 uzaDTkJUY+67DZCEiDtbysOa61Lb6HscltU19zKmzH4va/nspFO+O60q+O8MbSXh2PSfI
	 UyGU08bMASTEA/p3e5c5nC2WQEPQsZmbXlECV1j/Pz56YYP360xl4rEo0fgenC5eiqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
	b=DAoPD+dSUYD88e54imOnKOOgErnrBqRZjUhWmHfft6iznMdMpKoxIIKFzLuLAVWDeuSD
	 4DOiPC9gEYy47r+w4NIIvwvLTlCOgMXBtVju7h8oARl9dawTNsrPLF+7x/N7vNBrBAh23
	 VJew9KZSCdEDx6uvjMaezh7Hv3x7Z21VDNivNv6x2hcibFFhKmqUrx2WYmKSG0EBTg/5/
	 30XX0lk5dt+pTzMbgATgJLCvabQF9tke92djErfnyQmIuLY6ntAm72sGJQwkBZtHMOf2s
	 GvipxUnmsCIVguNRTn49TRoezWCHfLoxDZQMSUCd3zEpfdDPpzJn2qHGseIecJZIxSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Yn/MfNvo";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JEDG8yNV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA50606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA50606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yn/MfNvo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JEDG8yNV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBAXB884711
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2M5aNr9JQg+Jbo293JpJ0ZGJ
	xHNsNQUAZZKLc5iheK4=; b=Yn/MfNvonrWNFP2dMM4kJgkorBAyjHhruQbQ3hTp
	9GLAN9bvZV0n5cGJHUUBTi82hlHN0Ykq5U1Fdi6nyI/Fd4M6BTC2sDuWJPihJnW1
	tnAPS3vHCCRsYakewWqGHwYVoKzaj9S1JkOjwm5NAxG45ScfLIZrAiawX+k7ctD7
	iWFLLbZstukodzI98L2Z258FstBgy12l6c74XEj0fXZPzAcR31dvmorxNDv9+JWN
	dLQxtimSFh/fpVRiLLYtbmP3qz3GjS8Ep/lxVPoObmPXCS74yL6CVwKsmTCEcvGr
	ZDNeGlYFm7/sYa5CRGa6Lz1SxregtpfAR1XH8lJfTzbFQw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yh0dc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:12:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so792508985a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735557; x=1797340357; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
        b=JEDG8yNVqjF7vZFMZb4IPG4Gp3GOaGo+d65MxQcXTyOZqcBJzHUqN9RNSxcSRhE78V
         ybm2sPd2CgIWEQhA6kgKMW4YFjXqd5Xi66p9ecqn2Pm3Dw5ykOtzXLjd4svUFJFx/lO6
         feLcpvZfGJDyCkN4zBnlT7Ln2SigDU8IaEuOOm9syvfaGwVLqfU27UGqW24XSVp+NYRW
         OcUeEzPkqjm1C7f8WLIAxYeIahD71T+uIAOuXJBLPrmji0dI4ZrbNiqMw+XfW4A8PdYp
         zH3uBAp3icZY1WF1NWGl7oiMoE7iDihG3sRgA9XQTp87LPmVSe4Q7LJDtN4kse/o8Sb5
         cyPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735557; x=1797340357;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
        b=I/vpUcuVni8sUU5CKZKmAUNYC+0nkaKJuIjYFYc6LSM3wDW45I7rYVC3H31bAb56m5
         hax5wiueWnEm7UYETLZnvli+OopRXCUUycsf+AzkqC0egDKhFolLmmSzj9+YH9nXtFxm
         bbmz6riKTBMAZrYRokFLswyQJ3hwD/3njEyiPjgSOxXFhk2fCBdU+Fkpvsx4eGk0z+BZ
         iVhL7cergibNH45rHhR7gr+puWSlXKY5eWPYcB6M0m2/NKtTImzMJZP0P2AVxtOSJsGo
         3njsvSS8nxIM1ivlRTlLEn9Krejx+JR0DUcVbrjLOzfGjGbX+gBQILbu6YyIOmtlvvEl
         iNAA==
X-Forwarded-Encrypted: i=1; AL+hErGbX3XAyx5pxtrm/4JSC11rJmzzPddqQnSRIY0Hrw0DYh06893dwXw3LH/i5wI21sWZBWpoIU8UjSOv@vger.kernel.org
X-Gm-Message-State: APuU4Z+qEh4Q/qQfn0YMlOzN/iLgBgu6xS0ulWdBeGn3gWCWQLckmgwq
	FSLvn6sebu50xxVVq0WDPViqhOdnPqPjfCirfO15oLm/9FmcmjpYSZKTxoePBhJ8DE5hWnkH4QF
	3+MistiseGjWpGF/VTjf+IYh+0xJwXlEddSaEOWcZD7F59YEIaJznMvnvyZ2tShdx
X-Gm-Gg: AZFdTZdKy94Th5iCjZn3PD4D4nOvFf1bmr8m/lHJjKY0ZoFuk0SCYMNvAbmLrWMSth8
	6z93jSZKk4fbFLFtu79tjTZJZeHlfB2mAAjaUYe1kVOPXfNmKcUMMUvkaed1cfa8zajweMzTvIr
	zU3vdeRdkAaKaPEt0HHLJ+EPuJNyS6x+opMCfCBB3ACJ9l4uoMLxcV7kZ+5X0MSUBTvgvcHAU2B
	3EmF2L6K7m7h0Mpt5oLQoptOaRW6TXqR4EQXzr4ytKr0ihm9VQfflKVxeDaNGTvmq/A1p3ojAjY
	ZjjeECMO9hK9YNkcMEUNOW6htX1JmjAyRVaF9Iex/t2kIx9Y1WiCjgkawTlX/QLLDSCQEZ4UlSs
	ZYcyOr8aDE640aKT0cFz3/Hn+k5SHbQ+6uM3nZtDmxJYUXNCbYgDxGfSWT6fE
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2124762785a.24.1796735556896;
        Tue, 08 Dec 2026 05:12:36 -0800 (PST)
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2124757485a.24.1796735556107;
        Tue, 08 Dec 2026 05:12:36 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe0f76sm3718746a12.18.2026.12.08.05.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:12:35 -0800 (PST)
Date: Tue, 8 Dec 2026 15:12:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>
Subject: Re: [PATCH v5 08/11] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
Message-ID: <v72bzr54wi5eyzzb3mombhgubepwkr4mg3xamqbagvra4yzpw6@y5yoxkspgk2c>
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-8-144801dfad7f@yahoo.com>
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
In-Reply-To: <20261128-molokai-soc-v5-8-144801dfad7f@yahoo.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfXzXLMIy0OKtRk
 b1mT+mZ1EijQcg7hv2vctSaC6lgvfxxsQ+34mBUgCnuNrQfEd34xWQy2Mhx68gGBUKNKZrBeV8E
 mVWq8svisTv3eodzxvhvui5yqH+6qSr4xZ5pkWx+25JICipUPm7K2YL2c9Nj9Z6VBLOOF3I3PoF
 NAudxvF8p79Yp3I2bttKCPg2d0i9dLRR0ZgQP2/bbAIcUEMgQagfUOpUMkLurRyrzDtwpw1Npub
 oVc0OQ97HkOG13oupELo8G7I8ZOSeCrjutslDJjinZ6kgsQ7BWCWeqNeCnB9lWPoh/bWtZVQH32
 sl34skerX628Wd/CxnoOwOkI9bJAF5/1KNuw9yWxEPYdFf+eoAwiJYvtQ2p4ER86iEo2Pq527Rf
 pPehIjMhZ+T2w4AFvXJ4m/bGfRsyyNSShM9rE0uSQ6oX3kQnTxE4tGPSPK8rxnNJCBozmDETmP3
 Xl57261tdCrvzZv56cg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfXxixcQTo3MurT
 DXY5/4TAeEKkE9M3KuDE4VJxbgCYVyYM83ZesaSIzDboG1lwugyp6/8xurwPnLGJ+ADySgVGe0O
 qg86xgftJX6tK/qj5SKep52DXq4Fzyk=
X-Proofpoint-GUID: F90TT9yR6XIFZ3fq4PgtuGr5uhV7v0UM
X-Proofpoint-ORIG-GUID: F90TT9yR6XIFZ3fq4PgtuGr5uhV7v0UM
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b180246 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=CjxXgO3LAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=mT8GlbVYyMX8hUwtCVsA:9
 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

On 26-11-28 00:09:28, Venkat Yadlapati wrote:
> Kaanapali has two DSI controllers. Describe DSI1 and its PHY next to
> DSI0, connect it to the INTF2 output of the display processor and feed
> the PHY's byte and pixel clocks to the display clock controller.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
