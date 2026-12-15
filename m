Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364538;
	b=kxFR1G6Y0TEuJ/+MoTz4PpQCLjkcx6exoPrfjL4XQXjQneaUE12qjxj0TqnOZYNVO+yS
	 4YmfuZyxs9pWpO6Cjzlwi0HfghBMJL7xvbywMT7BqFtf7SDJf0Vx7g+v4fSFMUly04hjC
	 By+5446wVxZg02hpipP9F5hKaiTOu6BgLpPkfjnZLbu5kfiBUlsaF3SbX9h542VsEWvgK
	 QlQbg/jNwE13TjxdNWA7ty1Wpfs4uVOR0G8dx0B53aKMdbA6FoyJH7KjigfNFRkH52xdz
	 XtCoZULsc2y8H0ZnS1KMJGeo22aaWmOmV4MqiIUczBgl5Jqh9mc6oftfKvAoE3m1CVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=03/ZhTvArIKIQcqFtvABDb4hOZy7YJQGxpmJLD1ow/g=;
	b=sqMJvsrXQi7Ygm+afhdcQNkTTOJ+e6VuzOvdTv/fujRzDwatQ4IrPEcyflbU/M3kH9eV
	 rvmqpKZmmlnmZVp29uMqV5dPcVtOgW9ASZAIemuSCmRuaqgkKUQeBchiro/sQukUPWsUx
	 Aj/OXz1AI4grwF489hatP7JFT1/LwO7Xfp2fHgT7bKLfS+0RPDWijkEqbm3ISFg9CBO59
	 DR+hXmshwJaPH+nbzd5yC59iBdq2B/T86Y8FkKOWGuKv1NJKRp1N663axfCWSH2wk6Rtq
	 YNIFbSrib96AUCU0GtWBkjwTh49pyJGKx719wNI1kHLybHHruxMjGtN7cIMWuNuHnlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=RZqr2CDa;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB8D606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=RZqr2CDa
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so788079f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797364536; x=1797969336; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=03/ZhTvArIKIQcqFtvABDb4hOZy7YJQGxpmJLD1ow/g=;
        b=RZqr2CDahD8Cpum4qbOn061u+cSXUXi1IXuxSrpG5ECVyLvwGL1Ki/niyEvUR7n80L
         3gl2fWgAmwk5Sc4S4v2NqfQl2uegLz0FqZEcY6MfqDHRj9WuS066tmc9OlBcTLUf7dVu
         DD1xUP86+/B6qJaW6yVBw70z6nsEpa1bA5ONrq6SNKq4DXkUNDhFlC5hIXwottFGNQR/
         cQYnFhMdRHXwRBdrXfKxsbHJBfj9KPQwWfk2JOJ416e/MwpFrSheVlPwkCsY5lt0NFkf
         kL9HowTIjJSJe2gg7QeB8C+3ktOcpblWWmMngBpnoM8OYlpEftEQ72ZPDIq7bKYEe+qj
         kKJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364536; x=1797969336;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03/ZhTvArIKIQcqFtvABDb4hOZy7YJQGxpmJLD1ow/g=;
        b=DQQUwq1ZdfxwYzxAiFy8wxnOWtEMmzkDbiP+Jw4gjWHA7ypfjvOQ3xNTe8fRtqUTXb
         ncftpphYwzgi5w3F8uTJSC3zUTIGtjARox4XexrhbxCX/zyubepwUdPUg9/EZ2/oj11t
         3Y/cql3n8ia2ppZE/yLC+zB6RYwR0hkhRYxZa3mzUKjx+06dFMbXPmXAbwkhGcp+pR9L
         qnUBuS+LmyFeMlAJB9rNm6Zd79ipl6F0tyGIVgiSHjAKUU+ti/NuelVG+6btK6T++QCD
         aWox90NAvCF3Ec2bGxjj0IPkrjB46c0nD9woFZ+3bj6rrKic0SdJvFm0+GgRkYLrmw29
         Gaqg==
X-Forwarded-Encrypted: i=1; AL+hErHKrbVUFi7lpsyHfT5I8+7AjoQCdKeoclOECeI/lkMNGdU5VrOm5VBa/GR/2qhmyJ8vcqIqAfE5+R56@vger.kernel.org
X-Gm-Message-State: AB4q+uHxkKdA7Efrf3nsii4f3s22cERwivWZXr3yvs4sE6vYZMkcx/a0
	HzD9hNgJAYJHV82QRUiRyJNuRoM/kzxBgkPPY9CavOp2O+d2VKJFVZv3tAvweWKJ1A==
X-Gm-Gg: AZFdTZd3B/6/rQlRqpq3m+y3jKlSwm068Z+wgWuG2JgebRG1842sEuSMhGao1N1a+z2
	E/Fr0epSu8AlnaPFie7FyU9mO4Njhxu03o+mmwDPWQVQXhNVsYOXA9f1mW7Ym5PU4N6lx8JoPrS
	HTWdVxcvrhoPh5x3iafNvd9nt9ZBBC/jUA52x1fH/Uoau6cPEjYWgk58toV1GeW2JyWm7qs4X9m
	XAYlYwMB6j/UJ9GY4kRkREfIWmN5XA4nZgjf8sm/ZiXMv2/zoxrOwpqjBw3hUlXJ6RXmzoq1UHR
	MazAVjmkV1bTq9GaqiUctUHs/gjcSprkDomiCU1JSFcH8c7Kw9L+tTAbUIt7aytj76wx9h30hKD
	OSvJZEass0QoCyBjlGgm4AtAqMscJQQ35Hluio9ij0He9kEAZtmoiPGnGYeydHM5/DSFh4XjwVx
	NYVRUrVhQ3F3ClniO4vrpZjZRBiDjMZgT8d2sm9v6cMLQECA6qy14H+M4bh+CMJ8Fv3G3THLw3U
	BK8oSxA/OKjATdYK8+8MtPUtdgzc1nT3aYW8B+eSRRzTdinc28suWB1DX1fd6hDVi4NcH/jcxUt
	iarvvbL3iFBx+YINrqdx6abhBOjJvK0/Yflgaw==
X-Received: by 2002:a05:6000:22c2:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4ea5ccbf6dbmr492649f8f.31.1797364535801;
        Tue, 15 Dec 2026 11:55:35 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm615069f8f.44.2026.12.15.11.55.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:55:35 -0800 (PST)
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
Date: Tue, 15 Dec 2026 20:55:34 +0100
Message-Id: <DNLKJW41MC02.3HOBSABL6Z1BI@9elements.com>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 1/5] dt-bindings: reset: add HPE GXP reset
 controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-1-8197af91cffb@9elements.com>
 <20261215-modify-reward-0a509c68da6e@spud>
In-Reply-To: <20261215-modify-reward-0a509c68da6e@spud>

On Tue Dec 15, 2026 at 8:21 PM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 02:56:04PM +0100, Michal Gorlas wrote:
>> Add bindings for the HPE GXP SoC reset controller. Consists
>> of a single register which holds one reset line per bit. A
>> line is asserted while its bit is set.
>>=20
>> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
>> ---
>>  .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 +++++++++++++++=
+++++++
>>  1 file changed, 40 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml =
b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> new file mode 100644
>> index 000000000000..715e26f8fe41
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> @@ -0,0 +1,40 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: HPE GXP Reset controller
>> +
>> +maintainers:
>> +  - Michal Gorlas <michal.gorlas@9elements.com>
>> +
>> +description: |
>> +  Reset controller of the HPE GXP SoC. The register holds one reset
>> +  line per bit. A line is asserted while the bit is set.
>> +
>> +properties:
>> +  compatible:
>> +    const: hpe,gxp-reset
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  '#reset-cells':
>> +    const: 1
>> +    description: Bit number of the reset line.
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - '#reset-cells'
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    reset-controller@c00000c0 {
>> +        compatible =3D "hpe,gxp-reset";
>> +        reg =3D <0xc00000c0 0x4>;
>
> Highly suspect offset and size, sounds like something that is actually
> part of a syscon register region that you are neglecting to fully
> document.
>
I will ask HPE again, but AFAIK it is not part of a syscon register.

>> +        #reset-cells =3D <1>;
>> +    };
>>=20
>> --=20
>> 2.56.0
>>=20

Best,
Michal
