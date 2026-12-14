Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224094;
	b=q1jG1HGvjmO2DNTZRG6sK57So0Yt+6eU5JUgsnlQdmK+Gm6/LB3RmhlD3Fm01/pCc/WV
	 cKDpfoy7LRywXxcb4kR/7dxCYYn/WahG8P92W4SB1NiKrRU77nPcAo/c29tZdmBRhYWeb
	 FD+D4jV2JKogLQMqUuKqVSKc8KWWorEywczUcpRJ3DMGeQWa664Xw/UYEBxNyrfolGWWR
	 rmAdeYe9WFVQiKB+RSwlSkON5OWslFCCE1xmJWznfZBvLlos9iSUAjpZIplmOliyiebz3
	 QKvLq/nist/ZurVbVKAWyE5tNyh+g6Pq34J78RbjrMfutUKsch6lIJObAjx3l9NGqQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224094;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=ppuN5OnmJLIWeGVDZG3CaG9N+WbzebdsPk9y1XGFn4M=;
	b=33MgAQcSwgduGjojUQAI/M/s72I+MZXQRKYRkMEN3a0M+fkrIKwfNsXSiy4dsXKnDZqt
	 a5/sRZPnpC+rjthSiZo5AH033yLFgGWRDCDVkSKF+zM2ggbnXKLAJq60zADmxYFzS/RCE
	 uzDiBpZSJnTYOZsBhp8Zkn0SQsncs42Djrp1qOyaQJAj/wiw3gPBvYtFH/Y8eTbisKdfz
	 ghviOIb/czRNLHCaztQAfb+xFBtqJXhnp3AWgIJHVi36r3k8SYsGU9uSvDvncr0Lr7Y/Q
	 X8inVSYqYto+AFwFdBuHlmcWjr6fpxSWcelIPhNuY2RyNU5/2vR8LS7KM6dEzyWbwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=QcMU5BIY;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=S1CyWBRU;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CEE606A31D;
	Mon, 14 Dec 2026 04:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=QcMU5BIY;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=S1CyWBRU
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797224090; bh=ppuN5OnmJLIWeGVDZG3CaG9
	N+WbzebdsPk9y1XGFn4M=; b=QcMU5BIYhcm4rS5P59mTGI9aEYD6x+6FLjpLeATHE0mruVk5QG
	6B0NJc9V5qm92N7Odet9ZsZoomPx/RkjItCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797224090; bh=ppuN5OnmJLIWeGVDZG3CaG9
	N+WbzebdsPk9y1XGFn4M=; b=S1CyWBRUnwtlJKxoPJRLVhfhopnv9pZ7cXsy4DoNq+n1aokP/y
	5k4TW2fOsZU+tQHhdf6wYBgYvuZf+S2VmlScA5teag//ANNbyn2ZF9uCvU+FkD3H2n3lO1E2+SG
	RwabMMT/GM2r/I37wJEWeRrN4LH91XiYscuHjFT1oGbbcmhAy5uar9Y4y6jcvD8OcYtrqrYI+2O
	c42Zk+i8haeU29aCrj64Gj/ioz+EbIK29S4dqumtssALYVV6vhz5uiMxxAjyPI0NTyT2cJEFTqM
	SJ1TFwBUXr30h0Nb+HTen1ElX2pgPj07/36SuCzKd/g8YKpwl5l7QJlwY/cGiuu4X3A==;
Message-Instance: m=1; h=sha256:11qvhdzcS4VTmUP81Fu9HHtdtBDteyOPcjomPUZP
	zQA=:XlPD1T4Y7J7OB9rboMolDmd4YmUOzrQXYt87lOr3W1Y=;
DKIM2-Signature: i=1; m=1; t=1797224090; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PGRldm9w
	ZW5tQHByb3Rvbi5tZT4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFy
	bS1tc21Admdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:ed25519-sha256:Ia+P
	5lrbDQ/b9aAFAWd0nsQujwi07vxQMJrfyK+5yCG9Xk0baaNCx94jFb/kzJCM507z1Ykbt+T4
	uqcU9GaVAA==|v2-mldsa44-20261206:mldsa44:o622THHh/NwxeMO+CEd6peAI0N3vTIb6
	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
	AAAAAAAAAAAAAAAAAAAAAA0dLTw=|v2-rsa-20261206:rsa-sha256:JeCot7cNhid3TYbD
	uliXAl5Le9+xRuICTmPd+7E1dEL3CpQWTNzE5n4aJGIEqHHA0XpbKMXnTjfTH50l+Bla119z
	fasvw2oIq5w+c6qfbDwqCBJX/XjGebKzBx67hpXimbqc7b/JcCN1YQWXFjliWtDbNR0u7wwk
	LsNmRixmMkcV5kYPCDXVdlRiybuJ90MzrWzoHAl3MuqBf915gd6g0stkl+MV9q+YZb4saHTA
	uzFHgcdMgshlmvSB13/cbljs9x/QCCYksJusYfQyUIC11BTU1zSEp4Ukdu2Y7mAC3oGxgwOY
	EJ6488pj72koeTwUvNmtxRGCTVsIPRuE+u23Cg==;
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 05:54:50 +0100
From: =?UTF-8?Q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?=
 <barnabas.czeman@mainlining.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio
 <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Abel Vesa
 <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
In-Reply-To: <V8Q7Hev-AXhjLsLnYFuvcPyXiKTdT2ktDgFEFZ8-rXSVGdfsSq-xEKWbATk2vcK6_yI_HSU94kyCYal0tmxrUAtJjfJZMBcsKUOgtvZV7uU=@proton.me>
References: <20261212-b4-montana-dts-v2-0-df7648bf1c51@proton.me>
 <20261212-b4-montana-dts-v2-2-df7648bf1c51@proton.me>
 <f05fb2b4cfa79492b21f20646d368e4a@mainlining.org>
 <V8Q7Hev-AXhjLsLnYFuvcPyXiKTdT2ktDgFEFZ8-rXSVGdfsSq-xEKWbATk2vcK6_yI_HSU94kyCYal0tmxrUAtJjfJZMBcsKUOgtvZV7uU=@proton.me>
Message-ID: <622b69a45f59f45a8784b76771795cd3@mainlining.org>
X-Sender: barnabas.czeman@mainlining.org
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-13 19:42, Devon Openheim wrote:
>> +/ {
>> +	model = "Motorola Moto G5S (montana)";
>> Is this booting without lk2nd, should not be at least qcom,msm-id
>> necessary?
> 
> This boots via lk2nd, which matches the DTB using the standard
> compatible string rather than qcom,msm-id / qcom,board-id (same as
> other upstream MSM8937/MSM8917 boards like msm8937-xiaomi-land.dts).

It should boot without it, these devicetrees should be usable for u-boot
also.
As far as i know motorolas in MSM8937 family needs qcom,msm-id and
model property to make the vendor bootloader happy.
> 
>> +&usb {
>> +	dr_mode = "peripheral";
>> +	usb-role-switch;
>> nitpick: one empty line here
>> +	status = "okay";
> 
> Will add the blank line in v3.
> 
> Thanks.
