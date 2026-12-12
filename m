Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797036267;
	b=yCXh5iLbjsQfqkHGLY1HhYtCBwIq8TfhYq/+qsVXjI6+vfp33RqpzHnRoVdRvfe7SHGk
	 mszmkycsmJRFaq4iuvCEstX7xO2jIgrFbt2Wgtx9UhPF97NK0k0jl39bXAwS5+EfVvchf
	 QwVYQhFksvEGWaLeS3Ax51eMMwWr8Os1HL60jpKM46GFUYLRMF1o6ATf7CW+YSXrE3N+x
	 VtL9H6F1UjAsFGRHY4z2PSdgh51bASgZQLNBTWx+ufHkdBi0w4etCCvqq5Sr2if4UnevF
	 mXBQjpykwXHGvdb4mPrjEZLpQrSuUqEnYKRET6J4ULwsbOp8/xYI0/WV8M5NFgPQgHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
	b=paBrKjnW87pE3QS1QCSMXb+ZdIAl1fKRkIHzsWHBD0JBMrnfTjAZgYr8noiFdkxPbHTG
	 oKYoNLuyqJ8DVvqm56fZc86FitNkn038CpaH19KZEojZsJ5Qnxno9sTT9/v9C3Et2mbWW
	 jRA/jMajnoOcHP6Ptm2FAGga871CZqHbdD02XCFzE+0ibnVABeYKuV33/9m2XqNyk8aCJ
	 4+aGHDfwZdJt0GIRJ0b4rQjELEQ0IJc0AJhTy+OaCEER4R9ikHbkqK+8bAjYUtcJ+izEu
	 OEZe6vR9KjCyeqHqbcnTHOp4A/a/PN4/NDGXHEE4qUrKXwFFYYVACDbxIV2NPGWfE7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmiaXcL6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356B9606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356B9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmiaXcL6
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso876036a12.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797036266; cv=none;
        d=google.com; s=arc-20260327;
        b=mqOB1Y8fqi1Jqkyahwzmdwd9krC5beRW1nMpvugOeh1R1zm1q8SQOd2M2RC0Y5rEL1
         VLv71abIc5YJI8ogQ0nyj1WGSZfxnJkx0iSwBArGq0F/KarwkGv1pX1Ad/c/i59otsxH
         cEQmKjAkvdZw6nXoUjMCyftqdy+6JNodcP2w42hh6yVwhEMIXxfEL5icL+keiNZFNUHh
         AdWQFl0Gg9PF33Y8Gz/4xMXoMp6InRYShf9aBu2g6hhF5NGKSryUBMdyFsyW6WgIdzUU
         1MEH04zbGSIgZzN8PDQmO5gIDdaj6ngnJ4J+Ev2e/uGC1AGtYY7WIywNq/iFnitzt1KZ
         /vZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
        fh=TPnsxfzNXh1stDnFhOxTTKoSspVnlyqtzkOCVMD+4qU=;
        b=n+Iv1peRHPP7GPo4vnDI25GszzyGIHXEvVdDvLrTGJtwOeXqGcnjdJF4MH/L9n1zBv
         JQCB96E2jxBdT1eY26YAZkzJN+OzVx7fDdDEka18vm39BXN6rsayR4oOOSEPTXLQeAtD
         HhnH37B3sY9mK+N1NiP9S8mKKVKv+GGjvcybcSwPmPRmN7o2Di7MAhY9UqqSHBe2nVOV
         nkKhIIUlZ2KYKm9uPbCrx+B49+hhVTjG9JUQm+GELphuMJIp9pXPlmXeMeOBskTmX15b
         /e+OJ8Ca4a9SN5NjAAL32WH+ibEG/1HdZkKCDrNIPi90JCc0gQIF2KMLQhoAVDUy0UC5
         dkVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036266; x=1797641066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
        b=YmiaXcL63yAUF/Vio4/UUNiDFERg2TM9wZKRriJ7RctMgaatxDE5PCvA388HLT+a7s
         bVmHX7QKvwoK+Gv2oDItHHTbC2V7gmHYD9jliMNJr4n/mqrB1q3Snk8V+G119ykfxBRT
         yhJcZ3qv6xNlfQW/RNNvqvICRQEXdpCFwYJCGd5820GcNY1kBndzwddAG5Dww7PCyBdc
         70Ic22x63dotCNrrsY1WlDCwmMXHle2Fidw4eI3OUF9D7tM0JrcKWdq3Yy6hrAVTRSAI
         dLdUhNWg8HDfzn6O/+u0IG3Lp0+u2Tta0xGqXTBFrQjtanDWUVww2pfT2ZfizoEC2aGD
         K6jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036266; x=1797641066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
        b=rT2cFJsn8/CV0xFfJfVnovXL/Ny9MPp6pNX5NPJHRVXKfTwd+BVnYGBaugLeA1VVB8
         8qZ4XQuaGlNtQVbF2acc/8sJa24HmXejWW9oYUFLc9mQIXDmV+JB4hjjbi5T7jZqTLmo
         Qz9rZf/A0yJ89Qv4n46o4a3UGzKXGJVGHB0mLLPHVJiWE+KBcZ2aat3+IlQMkuoNWb3h
         DTy5QQEL2HocbOUU4Ls8jFA2OObw9/qm2thMjmPwKn/toNtWObwzvHd7cWThUp/BAjCz
         YxUJuMbXuzSbv/kjyBTpIHhOYdLEvZigqXozq7eW3eH65UNRuifRJ7pGyc5+GsXeuHSg
         aXbA==
X-Forwarded-Encrypted: i=1; AL+hErENcAGw/rH1bjgSUMuxZT19JcABM51wdtezPR/Y6iK+P4g3nhw6NwDwltsy5H3gy2H2zaqabFKkkJTi@vger.kernel.org
X-Gm-Message-State: APuU4Z9v55XN6fS/xlVLvc2Z/Yb+ziyHFtkyaNpzegu3SuaqB1ovUE6e
	2RML9tdDtZG+FtEbXWJNczorqeGFxsYmOdLx2jrWK40uWhkR7nBwjeyMEfaRLOsE9doOBcISemR
	r3/jYZpAlqBLziM+/j0VGX+QXPoDOcOI=
X-Gm-Gg: AZFdTZdoTQstG5NLwzZjlo2RDaHB4hZeNkdO8Eu2cTSU8YJ5gdKUAU/0kCeJRzCcLMW
	SKjdGBD1xBMychEchEhmmQAy72rluHA+KizWAkxzb31Q0EwpAvK2DEnUwsW2N4+TJXdE13A7T0d
	ccQPTLbStz6pcmbg6/2XYHwORltX0QHYZiTwVPlMVfOCJDawaYCUW0HRj4LHhshehkkgSLt31t1
	PBURwpkxTbZnULFnlQ0y3PIMCYt2rH4wfbHcfNxRgI2bYsAjW16mhCRRjo5vGiy1bF+VQIkrI//
	SDTdNR+i7+yNBsXsPziyjrJ4ZZzY7DGOvsstD7yQBEg88nwoIePD+Hc98Uiw13jafc9R9R3/054
	kzAjYAYRdrJ16fqjRWGat+9/k8y36dpIHyRvq0EIqKidbktqDLOOw6Iv4ITOeT3sFm4wGYXz63u
	opNC1kNHB22R3z
X-Received: by 2002:a05:6a20:4305:b0:3e2:7c10:d482 with SMTP id
 adf61e73a8af0-41f310801a9mr4735323637.16.1797036266435; Fri, 11 Dec 2026
 16:44:26 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261012100816.331033-1-pmazzini@gmail.com> <20261012100816.331033-8-pmazzini@gmail.com>
 <axyQiPfPj8tBwPPU@zenone.zhora.eu>
In-Reply-To: <axyQiPfPj8tBwPPU@zenone.zhora.eu>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sat, 12 Dec 2026 00:44:18 +0000
X-Gm-Features: Aa3M54pqWbgDnRp0lGnRzDfCc6Pu5PtUmqomHV0xkrRmUtSH0l5bKNlRmlAmcu4
Message-ID: <CAAxh=jt-0NguWrP66Vm_Xxk9fR9COp7x-e8U+JsKfyEt+vVQBA@mail.gmail.com>
Subject: Re: [PATCH v4 07/11] dt-bindings: i2c: mv64xxx: add Allwinner B288
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>, Gregory CLEMENT <gregory.clement@bootlin.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andi,

On Sat, Dec 12, 2026 at 01:09:05AM +0100, Andi Shyti wrote:
> pushed to i2c/i2c.

Thanks!

> What's happening with the rest of the patches?

The pin controller needed a pinctrl fix, which Linus applied this week:

https://lore.kernel.org/all/20261210182619.377618-1-pmazzini@gmail.com/

I'll send v6 with the rest after 7.5-rc1.

Pablo

On Sat, Dec 12, 2026 at 12:09=E2=80=AFAM Andi Shyti <andi.shyti@kernel.org>=
 wrote:
>
> Hi Pablo,
>
> On Mon, Oct 12, 2026 at 11:08:12AM +0100, Pablo Mazzini wrote:
> > The B288 controller follows the existing Allwinner variant.
> >
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> > Acked-by: Andi Shyti <andi.shyti@kernel.org>
> > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>
> pushed to i2c/i2c.
>
> What's happening with the rest of the patches?
>
> Andi
