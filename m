Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081426;
	b=BABCNM3pnIYZ8i6HiPIZ9dUZO0bcd7afdvV8PGyLDLfTHqJU8JDU3o+o3lRcruNz9gY5
	 aBzYNet7SCXgyDSMrXcqe2sfaQLdRPoFfwAKPUB4/fd78lPy+shMTW/pyFIuT6nRs903S
	 f7w+eBUtyz8XRuKVbLe5p9HszlMJ0cvsW95iB4uCBCXw72m8JlKOGfsNFg3I5kz/iMbKJ
	 gnzdQc7RvjQczGYMKIxHHxOiZmpqSMbIAwbMbNNNYbf0D3Uo3ZVzxcDbpmPhdIOG0QE1b
	 9auypEINfBYr0pgM1ZatdMye4EnUL3JD2USD6kG63wbnYtO8dAgr1foQdrVIJCDAOYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081426;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=lU/huCFkUBXBYOAaV5QCzp2Y1EpgRi6BCotCgrGIGp4=;
	b=HqCH0wIPhPuHYndqHwGu79WkEQc6DcsmwZ7naFRmdqdQslhktlRZMCrZSKhYDjeIp1g3
	 tztfIAp/7k7TaAem2totzh/zokuazcj8zcdKzRutnAd4jC5WHq2WMm71wxtnp8uRycgO8
	 865PRhByLo2fQ5KcNS8ENISXdWVd+IjXZ+DQZyOXmAJtN/Bfo2bd9UFwQJc9IJ9FcbdQ9
	 DmcEY51Ek/PQoKwitag6/jJujQUSngnajvUHsfOxqrDxMcEQkqa4kyuO65JPxN42Ytdv8
	 FS6SSWdCxxE83fU9AB3WpjTcVQPWfJ7gqhZR4axMriTm97BOFAVXbwPvymSod+NhHzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kagq4fiF;
	arc=none smtp.remote-ip=95.215.58.138
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A716F606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 13:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A716F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kagq4fiF
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=znCK/Vfsd0kKz/jdjxKSOm1upVLAcz8neeBoLm2ZBF0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797081423; v=1; x=1797686223;
 b=Kagq4fiFLOXQEJudaqGC4ePQCIyYOEGnVnXruCH0ZslxGH6urc/qvbytJQOpp9ZIvt7JcFhO
 YZm/1fU0CM5uKtfc8k9YxmcYi8u/YkRSxOFPUneMT3YS/M/Rnj/fJjtwFwgfZwVFEOMHwJOyUdm
 /HDjaYbCkL0qLHXN4E7pk07E=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 68574996285459df;
	Sat, 12 Dec 2026 13:17:03 +0000
X-Mizu-Trace-ID: 68574996285459df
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
Date: Sat, 12 Dec 2026 21:16:39 +0800
Message-Id: <DNIS6TNOPXNB.3F024PYU8OT1Y@linux.dev>
Cc: "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>, "Conor Dooley" <conor@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Paul
 Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 <linux-gpio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/3] riscv: dts: canaan: add GPIO controllers for K230
From: "Ze Huang" <huang.ze@linux.dev>
To: "Conor Dooley" <conor.dooley@microchip.com>, "Ze Huang"
 <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
 <20261211-justice-afford-360cb953ca81@wendy>
In-Reply-To: <20261211-justice-afford-360cb953ca81@wendy>

On Fri Dec 11, 2026 at 10:11 PM CST, Conor Dooley wrote:
> On Wed, Dec 09, 2026 at 03:07:39AM +0800, Ze Huang wrote:
>> The K230 SoC contains two Synopsys DesignWare APB GPIO controllers,
>> GPIO0 at 0x9140b000 and GPIO1 at 0x9140c000, with 32 lines each.
>>=20
>> Map the lines to the pinctrl pins with gpio-ranges, so that requesting a
>> GPIO switches the pad to its GPIO function through the pinctrl driver.
>>=20
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>> ---
>>  arch/riscv/boot/dts/canaan/k230.dtsi | 110 ++++++++++++++++++++++++++++=
+++++++
>>  1 file changed, 110 insertions(+)
>>=20
>> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/=
canaan/k230.dtsi
>> index 6dcb628a960b..d797f3a90921 100644
>> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
>> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
>> @@ -109,6 +109,116 @@ sysclk: clock-controller@91102000 {
>>  			#clock-cells =3D <1>;
>>  		};
>> =20
>> +		gpio0: gpio@9140b000 {
>> +			compatible =3D "snps,dw-apb-gpio";
>
> Please add a soc-specific compatible for this integration.
>

Will do, thanks

> Thanks,
> Conor.


