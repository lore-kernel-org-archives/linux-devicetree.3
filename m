Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323975;
	b=GamCSSsjkJHiPhduXEw3+iEdgVDrfjpj7c2oYQEbcNv8eTXo5P1rr9Vl61SG6QxXF1tm
	 1SJD5Qhcn/eivm+H8JaYBUK5fSDCfvnafG33YI9kAiVBxbUOVKf2OPJx5MLi27o9D+3sm
	 VklAQ/REiaLUJrBXSXm2XJGKvZXQK7SVOKf5q/WpO5G4TnwVU2k1g/g7yF1bpFCAQQWrd
	 Ikys4gtrG/5YjNFrMVqhjYN8e5+tUdruRBT8syi07ILc4Fx2W4KQC3jpYN6SDfve5CcZv
	 xrvvdRwIxiKDkk6n75XKJr8Qp8g/ilzM5ex2vxgJ+rVfoXm9bb2FEt4x6cxGGJh80Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
	b=wowbUsZRyZb3n3gmNWZ+3p1xQ/J+07uOlKD3lTALF0Dz+OVgC99XV9OKH4PQZv9673F5
	 P5YRDLbIMygSChIR8wEYhVyotzLKEqbyLaGjP5xqETZbk6BH5WVtwYFzdl57lRz4F4Jhk
	 8VNqJnjWDB6KtNlmHFgrQv8OHmuIwFHbmwdpFyRmgpu4SbG9D2V1BwHifrYX71QlTUU54
	 q/pkW1uiQPK+/dICRjXJmj/NP2Fz5EAjduqfuyQK5zH7+5QZXNS8Mn4OkUaYFSVqkgPKi
	 YwsUyLnfQzUlfk3CH28u0PHQGCu5L+nJQIlDiBXClPkvv1CEleM61Acd+h490JHhUjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCG9Mi1k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b1dCwwIv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47F2606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D47F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCG9Mi1k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b1dCwwIv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GH6H2932533
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:39:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=; b=XCG9Mi1kqwpMkN/j
	Ts34B19jI9O0kyjOOM/tbnLLaj6VBumt3YSHRstuWvJg1bTaQhq6sN99qPDmsFXC
	ejk6+bwJCIrF0jYLSzuwy/eS1CQHlOPFp9ExVmZiiCSluVN36w/eaJ63GzoEplny
	W7m2qME8xxU6Da6kp3Kr4AKts434asRYn4dCaZz34ARG5BsWLKVbwomH9lBenNOA
	FN2Ivs1Hz7YfiVSiRJiNxnLtj6ERE5DbYAPTWnYeXE6do560HPwhBXOsCn7QOkwc
	JOpywiTf/2rdb+KJhnR5/whrvzwpVyDfZlQrhAQamqTFQv4dUu3E8pQ8Zjw1+JCL
	tmq0CQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd5151q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:39:33 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b17eb5792so16307585a.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323973; x=1797928773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
        b=b1dCwwIvrdYOrTjIkXw0+xhkIQi6NKzpnhz3YBF1M+8ZlJ+uzAFOGZcGGPCKYnqaRe
         EOqVthII8t4QYBiPH21niMSzk/G0S+wh5tCXKdIRFsOTpB22k8EK51QFkcnDBqHjPOB7
         Hyg9DGNCNTu0+iL2tZVRfkoTef74R7/ADDhWCb/+RcxZs6EuXk8SE5fi74IT2M5HPzuK
         Awy0+d1B0wSIyOedQpGbUqPZSXrBbm9Vtoma2K3CiBG3fSe7nfbLUXLxe78Y65YZrbcK
         JBL+ntKgW5TJWv3S00mbh+VIyz5WIm/Al+ZF911GbqMT1hGofg8D0T+snk0LhsQzjFsz
         OEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323973; x=1797928773;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
        b=dJRrf8mOlK8Kk03LYzbTgJQwCp7px1JHRFPBZl1uBk0i0DGh/cBktZnY6JGMxWEhTF
         q9B/2RvZH0jAFn6CLgfvrDzEeVGLoukP6QT7S6SSwxYZMfnJmrg5WXEsThjZ5Ay36JPM
         5LA60/abiS2sn6M7wVTiS6llNfGYcb6YQXRkjq3xllKyL6GS+5mMg8mlbwKDVPQz2fFl
         RzVDk12cb13Ze9jR+QEd2xRnKP+D9OjKpavai2ff0eNZD2Ai5LA5ePNgP2rpEX3ltgwf
         8/tMHoXwI9BVWc1Jp6r4SngiagZjQfMD6L7CC8ZynNNGU9kzk+ZNJa+xXt7lrXwOuIHe
         xbxA==
X-Forwarded-Encrypted: i=1; AL+hErGtzLRnAJq3IFSYHl+6eSEoRWJJkTuxgI72GFN/o90dOLVVLWCPopkAjMvlOXMZu/omLYeFcLhFLFWK@vger.kernel.org
X-Gm-Message-State: APuU4Z+NvwB49FdBPT3F3T2VR6ZlIr5lbSUQSYeHGE+35fCJq7swKR+n
	YVFIgEv8HQWyqvc8pu+B59Ty5kF7UFzi2L1WXYKHOxOOk+I2z1qy9KXRv+11vSN8ypfjANAZhqU
	m+tD4cWe229Ki6oDus3qgLFHFrgHs+D5HnvZ3J+mT1blj+klhfwcOaNVK1sAZRb2D
X-Gm-Gg: AZFdTZejunLWqDIljqrPeotg89lnrKy/ZLvZ2f2crwqt0lm5DKFeVe4OEJKf+QmWwQA
	62E6IC+B/Q5kuq/Yxd+CIMaHW2xarTo2t+8WVoZGpaiVQhepVPBNRRKT2VKfNAp1jFiax3YnfVC
	RoNtuy5/PRWx661822vdy3VcnDW5Aqx89G1jE2WlpvwrWQEP3td0Hta65gul/o9khlksSB1JF6P
	H69X5edqLRJ75xUncaweRyZpIqUL9iiqNabbmT4xf6EGIXJE2ThHZQSd63XXTb8LejwLusng46x
	O40BAfuyDyBvP4nmwcYTPh6CyTJFRZs5feRO2bQJIWgkJWYngHndhLVuVxKoVUjmYBiL0vvW9FQ
	GAMw3TNfVNnipRXDvMI2dNv3C0YU6tPg+xdNJOU+H7Kb4d9izELYYG8J6VTIeBDwFss5vXYY=
X-Received: by 2002:a05:620a:a198:10b0:94b:3ad:634c with SMTP id af79cd13be357-94b03ad6bfemr1439516085a.6.1797323972996;
        Tue, 15 Dec 2026 00:39:32 -0800 (PST)
X-Received: by 2002:a05:620a:a198:10b0:94b:3ad:634c with SMTP id af79cd13be357-94b03ad6bfemr1439510985a.6.1797323972322;
        Tue, 15 Dec 2026 00:39:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm432117a12.30.2026.12.15.00.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:39:31 -0800 (PST)
Message-ID: <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:39:29 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52
 5G
To: korryasdlerto@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        David Heidelberg <david@ixit.cz>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
        netdev@vger.kernel.org
References: <20261111-m52xq-dts-v2-0-063289405882@gmail.com>
 <20261111-m52xq-dts-v2-4-063289405882@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-m52xq-dts-v2-4-063289405882@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20fcc5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=ZpIz5-jtHXeZxJRh10YA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXxVE5gYqOpMYB
 lDfEW7MtNi4CCu+WdiCNQndvfFexZza1fP5ApMIIs6gT+SqhtbY/MJE1ussKIC6Zgdi62eOGgg/
 DY3PBum/1SczwbmyWGL5/8QEejycII3ggHrrzSjkYodFnXSwTkDhRXTO9F3WHbFeRni5r7fVT/I
 aPR9m74+GqBfdtTaEH1ORQTNJKCa/sOrp2h7c/AqImvzIBu+TsKycfsk6tPRntO+xFtiLsACQeZ
 7kpeMI+oTtDsTkQ44vupRUNnl/1CW2TrJBQ3231/pyv9CG4vUIptTNkFpf+OoTYSlMl6y6PAA/x
 0r89HXz76vfnG+vDPPyNVuNDw0uB8cerxeG+151nVWc5xm+29YSf5uzzRf3VsKR8locY0iEH7l9
 0FHZ3GNOrhKEqnyZJon6+Kw8GnHuNaVTafSL8qj1NkWYP8OthispKG5lxKTVoZmti7R4u7yayJM
 +INH+toMcrI+vLlszEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX/yIo44lHJ7qn
 5wTKKlbWU83GLLSrfBBD37C83qu+vzXTUeiPFRhPx/sOo5c6OV5911bW21ffiipIXpNH+/fZbF5
 9YwZ+l5N5cOGJ2mO+F56odWBXqkDQi8=
X-Proofpoint-ORIG-GUID: dFiHRlJyE-CsK-1_RMLnGP3-273evT05
X-Proofpoint-GUID: dFiHRlJyE-CsK-1_RMLnGP3-273evT05
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

On 11/11/26 4:07 PM, Asdlerto Korry via B4 Relay wrote:
> From: Asdlerto Korry <korryasdlerto@gmail.com>
> 
> Add the device tree for the Samsung Galaxy M52 5G (samsung,m52xq)
> smartphone, which is based on the SM7325 SoC.

[...]


> +	/* NFC chip power, switched by TLMM 42 */

Some of these comments are too verbose, e.g. this one we can clearly
deducde vreg_nfc is the NFC chip power and `gpio = ` tells us the
other part of it

[...]

> +		/*
> +		 * S1b, S7b and S8b feed LDOs: below the stock levels the LDOs
> +		 * have no headroom left and the touchscreen loses touches.
> +		 */

I'm not sure I can parse this

[...]

> +&ipa {
> +	/* the IPA firmware goes to the Samsung IPA GSI PIL region */
> +	memory-region = <&ipa_gsi_mem>;

Please rename the label to ipa_fw_mem and drop this override

[...]

> +&usb_1 {
> +	dr_mode = "peripheral";
> +	maximum-speed = "high-speed";

Is that a hw limitation? (i.e. no ss/dp altmode even in
flash mode?)

Konrad
