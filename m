Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322916;
	b=ZEoYS35QUaSaniyiH7ceXQUt7jWQ3wbae1b4uaVQnfJN0n2XqNCjx0ybDGR4eVhonL9/
	 UTrfcc1ShpgiIPf/oQ92KosNMqxrsobryh8YM1J6Q5eP7tuyMHIvZuo5gz9uQ58bFL0g9
	 xfTF2WzhskaKcOlJGKIh4pwIfGKCMGT47KCgkUUOsyPss+36TdRmIpagnWc/Pov0AWKyC
	 KkNFrrMo8P46nu1B07f39ZmeFge0mpjKun0hFgM3YsAtfIjxBsXO17Ncei2PU7PiOK0rA
	 UhaCuAgrN+DWJll8UQOr3lUWuQEFJk+uOe3l0H2MCnnT6jiS0wP+7w31yXyfQz2ub/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
	b=jiP08YLcXYYtr9hQLvquEKbpIDpn7T/s8xArupCZt1XMFvKY42RR01VEHCzK3uibHkOF
	 mPmg55uS0CUgqY7f15Lg5cDuNUjj3plMMx+ZbiXUi4AOrFMQugZD6mGxFP8a2qKAHUPBG
	 2vx18XZVoCi6rUNChnX7RKtE4FBQZH5n3gLd20of4g/p9RmtoMzEUVg9DoFE7YSlKDSZb
	 fdaoEhxpdtTPD8QzqLCySNfdjcwiGUGitftcJMs/nWBeaVffcY2jXzpjkx8VNSW1XLGkZ
	 HRiGHOlmpoLLeEY5v2YVoEKsGn/tgS/leY/iSIDv3/7OCGkkYUl5nev3hJORg9Zte6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pN81JaKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAB1606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DAB1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pN81JaKc
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c344258d79so1106028e87.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322914; cv=none;
        d=google.com; s=arc-20260327;
        b=NmAtFDZZ1XAtxs+PVTYwnZVYZpk0nsLUH9eWbSK+Zgfa67wJgEUvV9g1Vag1q45GCE
         NZTkW5fbZtxXZwmlqfkunRRjoQVI22oujZ6nfUp31Mv+BERW2+ZIn1MSofTPCqlmbbOT
         RBjvZcMgKi5guimS00Q4EvUdTH8fLMX1yH0TxtMVyMsCPmkGKS+KxE+CW5Xo7sP5HoXc
         +KXZeceT/sBk21QCX6FnWf9pwuOqUYpjxruS8oljApLI5qH/zhfgvB6Dj+IvW3ypNRsL
         rfUxr8DLbtNpC+GkGCd7a/VmjVEqzZlJYCjdJ2855WUd/GtJhh83kAyyZRY7ltoLzgp7
         T3mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        fh=91/MJ9CBMtwE1Fs/5Nxov6kkw7bW+W+Rwc9vs3J3NS4=;
        b=DnavlDCW0cb/eYket9FaEswjTRjqDwcslVsTvxsjZz98TOzvWZol9N6aPBAJ4KgPCA
         RiPkg8+OIi6olS7VZjWJ3WbxMey2N2d/LKTInWueY3jwO+5GUANIZWrbFcHzIRHQLQNj
         tfBOUSB+dq822QR5pZaNP0DUiBv4sRdbCS2CCjlIAFmY+x9u9aow7Ajf0+RMQc7hERz+
         Q86L7Frb5bGB67mNHU+3Z146r6topITr4VVW11mKfQyCEfvzWdn7/KHAcIog8wxRPcZr
         eWXmCYGUuvAcIIdq3OEa/GSpmmTk7jpMhEdq/clncDdLz4dU8w5+RoZE7Ha96WrFHi0P
         ChtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322914; x=1796927714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        b=pN81JaKcIuKXeAxe0jVxTJ8JAGaeFaN7DlQt+OYf8s1WmNUNQrjdTXjdpn+1LLy3OF
         lNFucuSZHSVAZs/YkENg78EHOlF2xGjZ7V80BL/Z4aj/3UqKxYJ06uOEaX233B8aJSTj
         EINElX7uhIDhIF+hd38Omt4593QrxO1CtFe9AR5qWtgbWB4RIvcW5v3vsxsvNOqxaQmg
         0RFsDiRxwGxQhHH0AK3xQy2SrmNmz4TzBdrKw5kRAEAwDJg8DNnb+4jMv7YWFtHaSVZu
         P1t7OJhSOL4Huvrc9wQH6pKz2lQ6f/IvFzY91FPmb9gy8EgWkXJlLHoBJz1SLiLSNOoW
         fPHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322914; x=1796927714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        b=vIo8eVH5TLPqJZ+L3lQnkh0oFG/nR9RZIbVSUAe9GDGEz/w2O0vtcix4NDbv1tY+Mo
         UFYKzpOoVkaUWHuOuMMYzdmRKEID5wcCcOQwPfpeqb4zKCM0y5k6ZZbdvVLZRB/O6U4W
         CbiSsnGpcx3yT5sfiZ3ftXs9OKIBAEePjOzAV/GPjtQy4Y6DnzNwNfn/svTYjJkACe7a
         rxe+FFwfARN5//k8Twi4DvPhLdRP8SDPirnTOWnNSjXASnnNJD+IKKEUPIpQW84N3W/K
         UyZ0bYdboJ2NFTgbSVOIjK8v2cgczPo0iaT10VA+iwHduXouiJAEOl1llPeWNYW7aRGr
         +PNw==
X-Forwarded-Encrypted: i=1; AL+hErEFkzLQlpmjQq6dFdJCv9/XiWF91E8nn8Wk2QB6t111+zzuG0iY/S5rFNLFgAmksPySye66GZglF7/B@vger.kernel.org
X-Gm-Message-State: APuU4Z8y+gVxyLiiC9989yYm1y1vdkZMeu1lOjOJpSI8kTOl64BZMbUu
	r3YhVX4z0WSfuICcKAYrV2je7opF5mVyZoHP5sUcNIuOcTIaRQv+wc/+92AMwGNqEtKXS5d4MT/
	c0magGPu2D7KZ3yY9vMiDSWivbGSE5yM=
X-Gm-Gg: AZFdTZdzrlBFW1+qKyYbwnRpBxyF24FU5cvU8hXysLjx5UAHgjFX1kJu8PyA2VjASsZ
	rcDioNmeEuwgTKKwpXpZKLFVESiL86vfxtER9/akFJ1K9Ot6ClCdBXa0QNQOmj3+eUvuNhSDw1s
	4yOxdcP2oM+aPeo9Jnsoqi1oNXEeZev9wE7UQ8JSYa76wjmAcfhl6kHn50eaFD7XihOOke0K3py
	spJUtdkh/3pGARvxqqbeRLj5gDq6CHPdiGBuoh3LSMfv9WMT2Qjs2dP36c970zbQUmUHSvqPuao
	Beh56uYbzrqOIp4VJHi6bfM1ldb9A+jgqahvU2DwZfx5W/Tbm+wDc2hjkikSD8aHpKYezxDtP7z
	4gRK0SASAD/ZULdSk5gPVdAxzfY2hA+XgAaGu2Xnynl7Yn+Fa41nZGkmGsA+fsesasU+KSRR9ti
	i6slrCIRttw0ArznLVtS9Rc6/soA==
X-Received: by 2002:a05:6512:3f04:b0:5c1:a96d:911e with SMTP id
 2adb3069b0e04-5c37988e932mr784130e87.5.1796322914022; Thu, 03 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119134041.16611-1-festevam@gmail.com> <20261121231726.71aa1aba@jic23-hlaptop>
 <CAOMZO5Dp6KYkd6=hsK366x_83ji9tdumq9k5tWXJGvW0EeRpDg@mail.gmail.com> <20261129005010.6379977d@jic23-hlaptop>
In-Reply-To: <20261129005010.6379977d@jic23-hlaptop>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 3 Dec 2026 15:35:00 -0300
X-Gm-Features: Aa3M54qV4dbWWHugSoHGlnql49uy19Y8K8ix-0R2q97zouy9puTPj1fF76xlJ4A
Message-ID: <CAOMZO5BZqPFPStRwC2TpnjKjoj1s-svhr0Uaxh7hh2RiEWGTJQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/4] dt-bindings: mfd: mxs-lradc: Fix interrupt order
To: Jonathan Cameron <jic23@kernel.org>
Cc: lee@kernel.org, maz@kernel.org, andy@kernel.org, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, linux-iio@vger.kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, crofts@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

On Sat, Nov 28, 2026 at 9:50=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:

> I'm assuming there will be a v6 given other feedback.

I sent v6 with only the two mfd patches (3/4 and 4/4 on v5).

Patch 3/4 failed to apply against the latest codebase, so I rebased it
against linux-next, and now it applies successfully.
