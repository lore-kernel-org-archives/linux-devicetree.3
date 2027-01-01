Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791343;
	b=bP7678ZYBB8+5wlOTn2mndEftnda97qroEsvynBW9nfR5VSjGd20f8/NLMoC55Pyf6qG
	 tvejLJbJTDfeJQZLyndCGG3ytJSllmW3QqjLd4POkGUaxF7M2Px5cd/V8vo5SuSrqYHIO
	 9d23HBkEQ00+KXjtfnEu+KiaL/j1KML8uav8wEZnHD2krZb/43q+zrgjDyJWDYoq6TKCI
	 1yN/wyBYlT5W8NtUNiZnZXXK9GFIHcKTXisd+HUETBQLnkJvtTiyiajNEjnYAsejyU7q8
	 PMuS/WhYFQbnvsgll0dBWcmipX/Vehp7CnVi9/4BctYnU47/VR+FjdUXraIrwxZBNPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791343;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/xoqK3Tyzg60RUIxEoafgdEoTfJbB8BJIXSrkEpf3D8=;
	b=VlSYHQ0/ixkC6zVYLrThLEUoTjC65UHtveDLBs4CwsDCipNlgbwuOC2tn+rIBASUbQh3
	 rphC0G+/XRJ+VhG38FmFbmD4BKbB8qO8/FkWGz593GzZEC37r/wMSmbwWJ+gGbOCljo8M
	 pi7XQelP0hio89FWwNhiTWy9tzZ+drl80N+8EwS6Surv3Ez351n98jubVBhD3y2DLJso/
	 6B0pX4z2GERJ23kaBvA6vXVMCydboqoFjvJxgw5OCOlIBzgn5mE1C8pozXlmkfHFNrozn
	 2JEiRoPybQtL7FIMKS7ohIo3DXy/Xl/ockUlDzK9dITLIKjFfMGWs1w6o79LLw33BjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=MIGOBkbg;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D6B606A31F;
	Fri,  1 Jan 2027 08:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=MIGOBkbg
Received: from email.seznam.cz
	by smtpc-mxd-559b9bf58c-vq56s
	(smtpc-mxd-559b9bf58c-vq56s [2a02:598:128:8a00::1000:a13])
	id 17485acfc71ea1591b94a44d;
	Fri, 01 Jan 2027 09:15:21 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1798791321; bh=/xoqK3Tyzg60RUIxEoafgdEoTfJbB8BJIXSrkEpf3D8=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	b=MIGOBkbgh/cMdFxS9NRUba3PDJCI9RNK/79M42tH5VbXjGHlzBtGNs2OmsPdI9XJU
	 oW+RW7dPqG3X8hjaMATgB/IFoiGRYLkAoKmWeZXU0VDzZ8Bz8GW2/MitU7qw+lC2oB
	 qQ4aWOc4LN5kFcHEUOnC689kIexjG0GKl93HyvUas9E96Rdx1LrWj7cy828Ha8Dbcd
	 CGT/zT4oWYZ7n3W0blOcW5U7bLGThJ4bubCxpSOPulPOTnkCW0a4IyPSYxoPsrwHvy
	 vlNd971GBu0tHATberqqO0RCaX10EpSdGxPir+l40Alwjg6eHoe2i4S3aWImXeoBlw
	 Lj7FQTdo9DSRw==
Received: from [127.0.1.1] (nat-118b.starnet.cz [109.164.49.118])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id 05f58412-8c31-408f-bfc8-7a83e5796c67;
	Fri, 01 Jan 2027 09:15:00 +0100
From: Miroslav =?utf-8?q?Mr=C3=A1z?= <mraz.miro@seznam.cz>
To: Erikas Bitovtas <erikas99876@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, Miroslav =?utf-8?q?Mr=C3=A1z?= <mraz.miro@seznam.cz>
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung-a52q: Reserve hypervisor memory
Date: Fri, 01 Jan 2027 09:06:03 +0100
Message-ID: <179879076334.1342122.7894853709323411489@seznam.cz>
In-Reply-To: <91ab3261-d3f7-47c5-ad64-fba09b3e0348@gmail.com>
References: <20261231014816.267301-1-mraz.miro@seznam.cz> <91ab3261-d3f7-47c5-ad64-fba09b3e0348@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On 12/31/26 11:04, Erikas Bitovtas wrote:
> I can confirm this is happening on Samsung Galaxy A72 as well. I have a
> patch for it in our sm7125-mainline fork:
> I was going to submit it after the merge window, but oh well.

Thanks for confirming it, and sorry, I did not know you had a patch.

> Could you move this to sm7125-samsung-common.dtsi instead, and then
> reserve more memory (0x2000000)? That should fix it on A72.

Yes, I will move it in v2.

About the size: where does 0x2000000 come from? The comment in Samsung's
atoll-sec-common.dtsi, which both phones use, gives 0xb0200000 to
0xb1800000. Your patch ends at 0xb1c00000. On my A52, code runs fine from
the pages above 0xb1800000, up to about 0xb21c0000. Did 0x1600000 still
hang on your A72? If so, I will use the bigger size for both.

> Also, since you're fixing a bug, you should Cc: stable@vger.kernel.org.

The A52 and A72 files are not in v7.4, they are new in the current merge
window. So no stable kernel has the bug yet, and I think Fixes: is enough.

Miroslav
