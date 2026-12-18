Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608326;
	b=JDjqRhcVLeE8NM4uWHoX4QdSsZ/8VnLzRYu5EKtDJhmV6mR3a5s1KoMCcJEiDsGEcezU
	 j1s6IvEAthNPv+6k51ZQv/ZbYS8aRdkDLeVET5X/BDTn9/6BVfZ0JPX5INtufu3+QGf7e
	 oCylbIIeyO4+eaCdCMZDsc3knheNn7JYGNAoo2bSjNFSdvbOtQpdvXydBZ7W5cfj+16lr
	 PM3h4oZRIAm+kVPs0MNjgvrMO9VshvBy+6x6WXzUhgy1uLE0/extIzHg8sIaZDkpt3Uos
	 E4OxE8IGTmzEPbJbxPWTKpZdbvrTmJAKNcbJ47WkWMY42AYPKOgtwRO52u2AC4w1lPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608326;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=knaslzPfgMYCTlTXfgP3ZsLFY3y9K4b2HY9A9q+oVF0=;
	b=yqeSDwuCQl9poUA4FnZiB5LSk4EKNPnpPF6i98Cuuwg3XGVUlmoYqfOLUOjTHGW8l43p
	 T4M/uBJ3FPLgYPOMUZ+etfKNjQiAQrMQ2a1NsV6Y26u4Wc6wl0T1uw2/Px4qy8DQ6hNCM
	 6VJUQW6izNspcpO7lVGt2pdjn1Ba1MVKIUJZBsQnD6PSkYpo6nuRkAG5yeScsoKgUTDFU
	 9RhhsEtekhae9a2cPqWBsR6t+aSYI+itw7PQoX/ktgqJrJHSzWGabyAPgF/bI01wlIaN0
	 V4os4q5ySgPHgaXi+2YNt3kDT3/m65D+lHq5jdnu/99LYdU6aztAoSgRZgEQmffnA6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H3IAVNtB;
	arc=none smtp.remote-ip=91.218.175.106
Received: from mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969E8606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H3IAVNtB
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=knaslzPfgMYCTlTXfgP3ZsLFY3y9K4b2HY9A9q+oVF0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797608323; v=1; x=1798213123;
 b=H3IAVNtBuzl3q4GNdBQiZ9utNRJWj+i/78IlPaFpuSrRh528iv06j+9FXPMonMiNBNk8gfgO
 U2kA/1pEh6NRUJPZMRlmKBwdmGPKF+U7qIbJthql4JRpsMEQywyxgUjsG0FCEBx/WEnEehdSlqI
 0Ov0F7T7Y9N9FKGZBSltfRO8=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a780391a86fb1f81;
	Fri, 18 Dec 2026 15:38:42 +0000
X-Mizu-Trace-ID: a780391a86fb1f81
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 23:38:01 +0800
Message-Id: <DNNYYC26HE6D.3OW51WV3J6RLS@linux.dev>
Cc: "Linus Walleij" <linusw@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Ze Huang" <18771902331@163.com>, "Conor Dooley"
 <conor@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Xukai Wang" <kingxukai@zohomail.com>, "Troy
 Mitchell" <TroyMitchell988@gmail.com>, <linux-gpio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, "Conor Dooley"
 <conor.dooley@microchip.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: pinctrl: canaan,k230: Require the
 APB clock
From: "Ze Huang" <huang.ze@linux.dev>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev> <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev> <20261218-pastoral-finch-of-correction-722d2e@quoll>
In-Reply-To: <20261218-pastoral-finch-of-correction-722d2e@quoll>

On Fri Dec 18, 2026 at 6:32 PM CST, Krzysztof Kozlowski wrote:
> On Thu, Dec 17, 2026 at 12:59:48AM +0800, Ze Huang wrote:
>> The K230 IOMUX registers cannot be accessed with the APB clock gated.
>> Require the clock in the binding so DTs describe the hardware
>> dependency.
>
> So how did it ever work if it cannot be accessed?
>

This issue only showed up after the K230 clock driver was merged into
mainline. Linux did not manage IOMUX APB clk before the clock driver was
added.

>>=20
>> Fixes: 561f3e9d21a1 ("dt-bindings: pinctrl: Add support for canaan,k230 =
SoC")
>
> Describe observable bug - device was never working?

Once the K230 clock driver registers the gate, the common clock
framework can disable it during late boot because the pinctrl node has
no clock reference. After that, pinctrl can no longer change the pin
mux.

I'll explain this in the commit message.

>
> Best regards,
> Krzysztof

Thanks,
Ze
