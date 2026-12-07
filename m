Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635218;
	b=Ma7Zl9UY0NbjphTeDoWjyGyy2/CXudq0npVwLtnEWpMCk1wmiH9lKfuysmY86802taOx
	 zHjw8yzeWmJBflHDhxPXSBXw3ioCzpqbuOVWyQmBMLXuuI/yb+VozlDsFF54uNIzvhemu
	 OBQy4xWbg+7rtwUwbUh08gmpHWf7c5BBWKLywRdeX9PWZg5lVpTCuryI7j4TN+OePXZoa
	 NiHPVVQzxfjHxttjWbZpuiYAINLOz7ii+wNrnbzz3uC2+yOLiLL4p19EDHI6J7o5mGyZq
	 pb2N3fKNfyr3rtlyFH4aL0TeBzpkbJKRdwuUVEolMbyCd7oeDuqTmsrIhG2Rqwmbbnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635218;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+AGBjcI7JOfkMu7ju4Mw6ro2QEP7hsXHCBtnsrZoRzI=;
	b=jQ+tTMk21IftGnLk6J3qtulAQ+fQpHIfWXBu56iGraCbLsPISnWk/CvqDFarbsTXavNA
	 xh98Qm7DIgy4+50MnBH6j/igYnmAliuo0pWHC8cCYxltRgcaE3uk6pDFbQ8NtvQbdd2TU
	 y0/x3v/uOo9VDsI4fHGLkOBnPl5rkEJxAdH66MRTm5tvKOZdGdbKAXWxCESbx2DaT57q6
	 ial++jcKy8nIZX4Qvsss9pxF9xjIQ3LfTgqRsB/6wZggC1+s25lBcPZfmdKwltyC3yxLc
	 EhM82sCpRqbLUT4Hq3kbczyV9POC3zKnE2pt04guc/QT/qZ2seOn3yUWyCDTW3hBL8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=KITbOrbh;
	arc=none smtp.remote-ip=95.215.58.9
Received: from mta1.migadu.com (out-9.mta1.migadu.com [95.215.58.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00324606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00324606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=KITbOrbh
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KEl8KL/Tz1inxRhzX1ElgnKVbPfGcI9QPS7KaAaiS2I=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796635216; v=1; x=1797240016;
 b=KITbOrbhqIoUzGXDhub1WmRe/9696rvScB/AncU6IKVg06Fv21ugNNLzfU3xC/0PBk72WGGx
 K4Xs2G7HCV6+EONydAOmutMLHKaxmT3deA/lfkKyeR4KSdALIDeGPfSJBxBIMPDKhV+jL+6qZGb
 T0qaorbD+eJeI9pcL1oRDUFR9pDjL2LyVOz6AdeVFOLZ7qjUl0MjP3vgCRAZB7RvHEfMpFMwuZH
 jQ2XygoNGD5DXlwb+R6r5vnnJkyX2UpyCSRFrutvoJXMQv56MrAjXmWgUsWMe1VYBQPDugjx7xv
 HBx0Z2+BP2Z9E92J5D+fgYCWqwpn4p2xnYl9nGBVIMlLg==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a1cd58189c84564b;
	Mon, 07 Dec 2026 09:20:15 +0000
X-Mizu-Trace-ID: a1cd58189c84564b
X-Migadu-Flow: FLOW_OUT
Message-ID: <24644524-68c3-45f1-82ac-2a3249c907a4@packett.cool>
Date: Mon, 7 Dec 2026 06:20:07 -0300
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sm8150: Add BWMON nodes
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261207090656.158494-1-val@packett.cool>
 <20261207090656.158494-3-val@packett.cool> <sashiko-outbox-253678@kernel.org>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <sashiko-outbox-253678@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/7/26 6:18 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: sm8150: BWMON nodes placed out of unit-address
>    order
> --
>
> commit fc1b58fd233b1075f455fd223004ac5435525995
> Author: Val Packett <val@packett.cool>
>
> arm64: dts: qcom: sm8150: Add BWMON nodes
>
> This commit adds the CPU and LLCC bandwidth monitor nodes and their OPP
> tables to sm8150.dtsi.
>
>> diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
>> index cef84fc3da3e1..78f428ce74ff1 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
>> @@ -1831,6 +1831,106 @@ mmss_noc: interconnect@1740000 {
>>   			qcom,bcm-voters = <&apps_bcm_voter>;
>>   		};
>>   
>> +		pmu@90b6400 {
>> +			compatible = "qcom,sm8150-cpu-bwmon", "qcom,sdm845-bwmon";
>> +			reg = <0 0x090b6400 0 0x600>;
> [ ... ]
>
>> +		pmu@90cd000 {
>> +			compatible = "qcom,sm8150-llcc-bwmon", "qcom,sc7280-llcc-bwmon";
>> +			reg = <0 0x090cd000 0 0x1000>;
> [Severity: Low]
> Should pmu@90b6400 and pmu@90cd000 be placed in ascending unit-address order
> before dc_noc: interconnect@9160000?
>
> Documentation/devicetree/bindings/dts-coding-style.rst specifies ordering
> child nodes by ascending unit address.  Although
> system-cache-controller@9200000 is already out of order here, moving the new
> nodes after sdhc_2: mmc@8804000 keeps them in the 0x09xxxxxx region of soc@0.

Yeah I "glued" it exactly behind system-cache-controller@9200000..

Hard to decide what's "better" when existing order is messed up.

