Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108293;
	b=A/mVaWO1UEPAtdJrCPX9vgKr8LvV5tTQAGXZvzrlRbkx2liGmWSbyyqNGAeaVtsgBq2V
	 YN7ho7t4FzDgGho3GamMZsT+zfWjuFyMSrgTbLZxNk5wFEQ+xzinTbgtqAqdxUBc0JpoP
	 4qeB/HuHNK7LGI+2VjS5iHkp0mHMMEWCFrqWJfkcSrIVvg/ElzwRs8ayfgZoC5li1jO/g
	 qUf3z5cvEqf50N+Ff+GHGvJmfZGhyQzr/BqMZM8ps2dv4fuCMlVHwDRGzAXUoj7NtmyU6
	 ON7gBa2l/esiYi+ywjbd7t+uQbJ7RaF36zu1pUE72Dc04I9QKgGBYMbByIR5fq/M10w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=loIhYGCI9uAqsenspv5yIQ+5g41LJzxPjj5aP546I1w=;
	b=lqAcQ6NG6gB3JwFZXnRTYd11s2lQXlDi3sWeUhu8rKbuTqWyx+iMVaSTYlgyy3vQZAiI
	 4Q+0zgH7hZR+aSBQyAdmK1CRTIbObSwakymcguk2NMDRkVJfuMX9214kSGHpSjz+CdOPY
	 m9kr2ljmbECKlVfUR9QOBD5NfRnLxS/w8YWKkOOmNlrj59+Xf4Di51UUo1FerUfqTefcc
	 CT7v3DExCXmbGADXKdw2OtC561BiBmAfOvD7LQC5GdCKxVQtiscL92TqwrAqBsDriYKC3
	 HX37lpbwwzDg16NB0bjladO81Ehge8Q7X01dSHujwcIRy6N0OOiVl2721hprtzdF+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/5LUvSf";
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F8E606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 20:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/5LUvSf
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39d5028deso1469497e87.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797108290; x=1797713090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=loIhYGCI9uAqsenspv5yIQ+5g41LJzxPjj5aP546I1w=;
        b=e/5LUvSf0AQk4QsQ7yMAF2BChaqqpd7DicjLxtG+7KjaNBF0exHDcKVB5HTwA/WI7m
         t1nU40ha5NtqDCmzb8Ll0Pxbk5dcrjQoMYY8OV918ehiYZxGVgqDsPh0Y0JdauMnakuA
         v8Z1O0p3vtgtYoWnfX0y52eByrTZzIP+0yiIVa6PLztA3Q+L+p6Mne2qs0EY4TWoqhl5
         YYrF99mLh5a+jJ2EsvJYmLrPG2UeaIWhHfTLAup0wLxqajSWQdnbWGNaeI/z0koPYPId
         XDSIhQnXa7hzVURo4lQ377ewme8ioCQTqqgTqeC64Y+/ymwGKx15ua9EAKIlW5SaxfSy
         Y7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108290; x=1797713090;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=loIhYGCI9uAqsenspv5yIQ+5g41LJzxPjj5aP546I1w=;
        b=T8Hrds3TIP/sisNi9Lh+ms1oC0YvmdOKSzCTmkhBRe7rczyw4QWfGMkz8n96CsW/+/
         36mMDjFiTPUmTKKsThDnsxCcCkGP+XorOINXJUH0busJU4iaCD7JwZ71/RM4RnwHJRao
         eDV/fiS6QGuCJZ0C9Y/DKcqueyh0BusUA1Bh7Rz2haO+9lwfBHSYld3OzTLrDuG7xRGF
         t1iEb7dxkWW9gmj4j44mErCC66BzvpXHFAmJa0MD1kxOucimLRyWP5FGNygHgZKKyBy7
         Hiemqx53xYHyNoy68iPwb6IbBQhHksx8yUgxsGiyao2qPNodn/8Q8Hx/JfQr/JlKvaYX
         7MEA==
X-Gm-Message-State: AB4q+uH9s1F/JQrz+MWd2w/qJPo/5gUzacfokHBaaY07wPeF9qcWALh3
	2UiyqugUQxxGJfU7iRYO+49Z30BsLoM6OV9BEZ7o2Z1TYMBHeFmDjYC1ne6vqmbOaYE=
X-Gm-Gg: AZFdTZdTjWLa0GJdNkHUELkH7wb/5YNaOWRRgD33Bz5rP4P6qz83Zi3EAWcn3+qP/PC
	HCGd23eOmBQ/oMNCDZQKb62+UWotW8SoSijsgSkoqL2nYaR0uAodYnIvMWWJ+PmlLHR9nWsnEx9
	F37sZx93BxYtQlN3aMpqeBUIrqe8s/V+YtTpEXczyTDR708icLfMdIC0FzSzo8t4QS0Pzf7voq5
	6PGfouWDG23cFColjUFisFASPKjkn19F5dvLK3jtddYrvXbc9VzGNb4TSnyVm1+vlv/WpQ2WrqR
	WCzGtvut6CmpmGsLtN7XawQQaGtTeNmta/jV0Mo1rRC+HqHK0594/sZf5mcjZ3zGtAWfUQhrSyS
	djuGklUcR9x0lKYpeknD+XuQkdPtd0RZpzFLE3JnSbHC3AiTdntddr7WqZ+/uo5FpauD1XdC/Nf
	xtV5Q/5npjdFFvJpZQCY6udA5vgppRCH7fM4SuxhNZ4gF350vMer68FvFjaI+ns0sX+iiiE84Fp
	BCWoo/CMMQ3JQVtTT2ZeQn1SkN8V41zRTDpnwHrETUmxq6IR4uirCdGzM8hxsvJnsAVS63nCoY5
	pUP3s6nad4qmVjo4f7f02cHf05G3uqHDB9tLbaylhLMbff8pOAxtmwVRrRQOrkoqYLWXCk9QVWB
	E/6PuRA==
X-Received: by 2002:a05:6512:3e1c:b0:5c3:36ad:3736 with SMTP id 2adb3069b0e04-5c515f6d599mr496246e87.52.1797108290097;
        Sat, 12 Dec 2026 12:44:50 -0800 (PST)
Received: from [172.18.0.9] ([213.176.17.252])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89b67sm300809e87.21.2026.12.12.12.44.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:44:49 -0800 (PST)
From: Neko <nekodevelopper@gmail.com>
X-Google-Original-From: Neko <neko@altlinux.org>
Message-ID: <7587a32a-f0e7-491e-bc46-2ae462040fbd@altlinux.org>
Date: Sat, 12 Dec 2026 23:44:49 +0300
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
Subject: Re: [PATCH 1/2] dt-bindings: media: i2c: Add ON Semiconductor
 LC89821x VCM
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 media-ci@linuxtv.org
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
 <20261212-lc89821x-v1-1-6cf5f1e1f5e0@altlinux.org>
 <sashiko-outbox-265980@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-265980@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/12/26 11:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] dt-bindings: media: commit Author and Signed-off-by email
>    addresses mismatch
> - [Low] dt-bindings: media: onnn,lc898217xc example uses 1.8 V rail for
>    vdd-supply
> --
>
> commit ef8bf580a8d47b2a91738c4ec99ec81a36a277db
> Author: Vasiliy Doylov <neko@altlinux.org>
>
>> dt-bindings: media: i2c: Add ON Semiconductor LC89821x VCM
>>
>> Add devicetree bindings for the ON Semiconductor LC898217XC and
>> LC898219XI closed-loop autofocus voice coil motor controllers.
>>
>> Signed-off-by: Vasiliy Doylov <nekocwd@mainlining.org>
>> Co-developed-by: Frieder Hannenheim <git@fhannenheim.net>
>> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
>> Signed-off-by: David Heidelberg <david@ixit.cz>
> [Severity: High]
> Should the Author address match the Signed-off-by address?
>
> The commit Author uses neko@altlinux.org while the Signed-off-by trailer,
> the binding copyright and maintainers entries, and MAINTAINERS all use
> nekocwd@mainlining.org, which triggers a checkpatch.pl mismatch warning.
Will change to neko@altlinux.org in next version
>
>> diff --git a/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml b/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml
>> new file mode 100644
>> index 0000000000000..2508f88313bc3
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml
>> @@ -0,0 +1,59 @@
> [ ... ]
>
>> +  vdd-supply:
>> +    description:
>> +      Regulator providing the VDD supply (2.6 V to 3.3 V) for the controller
>> +      and voice coil driver.
> [ ... ]
>
>> +        camera-lens@74 {
>> +            compatible = "onnn,lc898217xc";
>> +            reg = <0x74>;
>> +
>> +            vdd-supply = <&mt6358_vcamio_reg>;
>> +        };
> [Severity: Low]
> Does mt6358_vcamio_reg match the 2.6 V to 3.3 V requirement documented for
> vdd-supply above?
>
> In arch/arm64/boot/dts/mediatek/mt6358.dtsi and
> drivers/regulator/mt6358-regulator.c, mt6358_vcamio_reg (ldo_vcamio) is a
> fixed 1.8 V regulator, which contradicts the schema description and can
> mislead board devicetree authors.  Using a 2.8 V supply phandle such as
> mt6358_vcama2_reg or reg_vcm_2v8 would match the documented range.
Will change to reg_vcm_2v8 in next version
