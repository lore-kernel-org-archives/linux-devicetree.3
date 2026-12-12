Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081732;
	b=qKh7vyKXp9eYZHGqxMWxgx1TziNWZiPObJnvwvHHConZldsn+Nr+lnApcBj9ym0V8zU/
	 Uh2JaE/iY/T1P+ztQVnYwBsXLZVEt4uPkq5q4XDsgn08y5dmLpII8wFTkqeNtg4LOiLRQ
	 G55n0PM21Kh3UZXf6SA4nJ8rkbwvRTefyR6hjrHWFjbEX2uPZV4mMlM3R6//nNQ1mWLQX
	 7ynjhlrtUy+4AvVPLcXqaj6tWpm5VydaZ+9tfTrBn4ns5OXZKZzIjeBZoW+d8AQdX8xog
	 vYNKF1Ef6ocdbrSb51GTzzVHTW29OG4IUR3jPOmmx7KJ1tRk7LfdG4IaY8H4reVT5sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081732;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:References:
	 In-Reply-To;
	bh=h8L/KFgVqzWa5bdN3LdvVY90Xx6L2bRNphrVesIV1yA=;
	b=cUIev++DWOdLa8cZJJF1v5TosMDHB0+4gygKriLU8HsJbBmXMcN+iXhaWd0eBbLsxMhe
	 DIbm9s7xQj9KfM6S1uo0umlDM6lyCqiWWDRG98HMPkQQB6EF5x7bre21KzvsHxt+r1bwp
	 awWdqqZZ8ykw2TWEiA12XbMQpoJh0z3G0fqF2RoI2jK9EVXgKembr0NV8/+4XKdExg5bN
	 t0pbbE+MZP9AJO2iLjST/+pIENDW5ZgDAz+2cTZczujwxhehJ4ggHSGBqb5I9L6YoJvj9
	 7hniGFzyxrCso2krGVLkboyv15qZz50NEqp3G3YjbWkdoPmfebnRI1zdBVxxtofb+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZxzQr7X3;
	arc=none smtp.remote-ip=91.218.175.137
Received: from mta0.migadu.com (out-137.mta0.migadu.com [91.218.175.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6641C606A32C
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 13:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6641C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZxzQr7X3
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rfUi8PHl4WXwX9xh87gIYiGwTt5EQ4f89DObLa3Z04s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797081729; v=1; x=1797686529;
 b=ZxzQr7X3+qf0heMA9M04bPvAeR34JzZNIW4RpuM85SIrPINgvAUN0EhnGaQbkyENUTH81MDl
 yZpGEw8zZ1Ajuu7M4v3Ta1pD8oYoW8MLKRmwKgUZfD89U8PlTCf7G/xGxjrIHQocMpA9sS4DSYZ
 Ae+NvRAVLMq6T73uPb4DFLO8=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc3501a5c57c8756;
	Sat, 12 Dec 2026 13:22:09 +0000
X-Mizu-Trace-ID: dc3501a5c57c8756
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
Date: Sat, 12 Dec 2026 21:21:41 +0800
Message-Id: <DNISAOOAWIPL.3OGKB7XMHB0LD@linux.dev>
From: "Ze Huang" <huang.ze@linux.dev>
To: "Conor Dooley" <conor.dooley@microchip.com>, "Ze Huang"
 <huang.ze@linux.dev>
Cc: "Linus Walleij" <linusw@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Ze Huang" <18771902331@163.com>, "Conor Dooley"
 <conor@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, <linux-gpio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>
Subject: Re: [PATCH 1/4] dt-bindings: pinctrl: canaan,k230: Describe the APB
 clock
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev> <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-1-1412e6c93649@linux.dev> <20261211-party-puma-0287e137b79d@wendy>
In-Reply-To: <20261211-party-puma-0287e137b79d@wendy>

On Fri Dec 11, 2026 at 10:07 PM CST, Conor Dooley wrote:
> On Wed, Dec 09, 2026 at 03:05:35AM +0800, Ze Huang wrote:
>> Describe the clock used to access the IOMUX registers. Leave it
>> optional to allow existing DTBs without a clock specifier.
>
> Sounds required to me, without this the hardware won't work properly?
>

Yes, if we turn off APB clock, pin controller cannot mux pin funtions.

> Can be optional in the driver of course, but here I think it should be
> made required and have a fixes tag.

Will make the clock required in dt-bindings

>
> Cheers,
> Conor.

Thanks,
Ze

>
>>=20
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>> ---
>>  Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml | 7 =
+++++++
>>  1 file changed, 7 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinct=
rl.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yam=
l
>> index 0b462eb6dfe1..e7b7cdd3d872 100644
>> --- a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>> +++ b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
>> @@ -21,6 +21,10 @@ properties:
>>    reg:
>>      maxItems: 1
>> =20
>> +  clocks:
>> +    description: APB clock for the IOMUX registers.
>> +    maxItems: 1
>> +
>>  patternProperties:
>>    '-pins$':
>>      type: object
>> @@ -108,9 +112,12 @@ additionalProperties: false
>> =20
>>  examples:
>>    - |
>> +    #include <dt-bindings/clock/canaan,k230-clk.h>
>> +
>>      pinctrl@91105000 {
>>          compatible =3D "canaan,k230-pinctrl";
>>          reg =3D <0x91105000 0x100>;
>> +        clocks =3D <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
>> =20
>>          uart2-pins {
>>              uart2-pins-cfg {
>>=20
>> --=20
>> 2.56.1
>>=20


