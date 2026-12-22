Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955798;
	b=YHkbboJw9rb5QZSrSYsKKpK6Nqh8/ed87s5MstyIJvdc4MVRtXMO3afd+Gsxnt4VZFRw
	 U/maO9B07WJI3o0dZUhJ4/8vag6Ke8hSarRa6w/aj5MckKHcnS8xEQNJpBuE6w7ImbPvF
	 7B1OPycFNyT1G+XwQESZOSwA1SzS9gWDiM/Tf9nTCZOFqXkioWUgzTKuJ4fI2carKuU5M
	 aYuO/Y913plGYk0JU1iETJspU2VJKmt5MUf8Q0jd9tt3ZNPAW8ZE2K3Dse/Kk+alaw26D
	 A+2Ndw6ylLNf9ek/OrzEOxyhB7FiyxdWA6bAcXG6FlaQ4t7T5XsByr4j1D/36MJI+8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
	b=e+Wik4ixLkBRDTVNTcB8oSTU1CPoRx1sFbx1vbieWjwuNk+1MOqByY2XCE2bp7YRqMnX
	 gS+4a5vc/p/xYUjoGxu4Ey4KBRAebdFzvgV/vZCDxbGHWYRs3VXj9rrXYZsiImEiQc94e
	 oRFFv83rp74z9eniqt+9z+Y8lMy+3jiSH8mLc+wyZKu0aAXZsfznvQBaC9FXErq44048J
	 8ABFMoELwZ5T7AIzWPYc1PMvFhB3a8jmYKtpVIiG1ye3b8MreEB+nZ+T6hIeFrGQ8KyPp
	 Ia98t9Im3M0ndO81mnG2YO3NsISccGAIhiO7qq77LneCA/Gg3Z2PE3y3x6TlUL2ZIaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jl10PWWh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A303860A6F51
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A303860A6F51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jl10PWWh
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so326501eaf.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955796; cv=none;
        d=google.com; s=arc-20260327;
        b=P646U5TCVGlcpgLtNOKLrLuzi/Jrj+24lcMU+sDp8XMi5fjO7l1b9TIchwJc7287K+
         voq9Xexm5aX6Nezcng3LWCawYFZ/8HZvFAXMhgxAlqll9gG8lCRfdxFH6wXrlTv/Yxj8
         lpH65+J5xB/JekltOlBFS0DRBcroHg9cM+Czh18TWNXaKLiLTZf8jR0CPqiami1M8EKG
         OvR3V3BMVJP5cgj3eL/Yr9whXaGcqrUBw5BjxqKHVgefhqvhJLO0yRwmuyi7VhJ5bMzI
         hcLQxgc8/i19vbRhgcpyU8sUv3WVPaEJldmwFkC/ZvyTF/Z6lI+G6jJVEeXziAQs0a76
         VXuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        fh=pT1TM1QXz9k5tAy8PPs57KxuuvEjmCD4oZWZBqc8W4E=;
        b=UoyZhrq+QJaQQw7vN7LKCmwErSkmMeAmurOEZQoQsZyPXssL3iv938g/GQR7musoc9
         sOfkaavKAnaFE/gUmpnymQgULuXFLAfCC+Y3xx6/24JapIutJHhftW6F45dPwrMy2ZkG
         7+KmeyESLof4B9pOTNutpEqi60CAJK/BkXyNSxKAew/8q5FydfofRnc3Qtslz5WSw2WC
         kKJW180Jmy0dAqTlDls8z7gca5eiPULgGY3o/8VKX5wKDr71xCVSGyDwyE2Bbptp2RQd
         YYVUBS4HwRQNA0Az3HijdGq0tlQ7d4WGKZQH1CwkRiJY8kZJPkr3Yk32kQpHhsA7pypY
         HN7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955796; x=1798560596; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        b=Jl10PWWhpHvScdf2p2htycLrqtWf6USzrw8oGGIxlk56HaBC4thBpkuUy3gT24Aq+U
         8PUkM/1oH3EJJZC5lf9uZFub5VuZpotEyYeZmAQG3+6MyAVhIA5PBVhY5dbBLdl7v21x
         tb1fFL45XnYdKHHomCzsO69Qemw+RcDpQNIRSIj3VItaFmPZVWRISkXTQDZFf0cbi9w8
         ijopvnHWXW+bHMCCjoUaGI/wgoxYgm16H9GO1oPqoS2Cre3+nPey4vxAEmgBU7L+9ju8
         dpXJyodkVIi2MBiHiAk5TQVE8a2I9bWwRMwbRw5XkhRRZR7je3w/OEUaO5TEZxKqIhO9
         jRIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955796; x=1798560596;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        b=pUVSVVE+/aJ1UJ8AiV82SQSdNlq7GDw3fCwkl2OSfKEQzcUEog23E5wAXRaVM3qCv/
         ph7ZhC1W1386NhqN3cH65d3OkATy8Ndf8phPot0VclkmeebCT9lQu1IuumAru+oYp+Bh
         jyecl/ChLGmkMrU5J6nGmY38o0X0EAv2fmFCeSYu4JH5W4UY1Vvuyppsh3KCGExD+b4u
         YqIKaylCJT3MHRCLdx7zyQAh+610QkMptl7SP+7QIeQ5IjdloOX69jtTQ5O46rxmcRkt
         w+/RE1yg4U1I6VEq57s67p5PaCTWJebjujNArcJMbmBXDn4e6MDEEAeG44zBOCFcVkfi
         hoGw==
X-Forwarded-Encrypted: i=1; AL+hErE7IQBM3WHFYQyGzqsj+nevzGgNAjjijFXGnFWAHRX1A3TlAyL/+BPAA638S/I4jegQV300rbuiQgCk@vger.kernel.org
X-Gm-Message-State: AB4q+uFxdcVVuyklQKG+nj9Fd2K4T6sGn2pcXwU/J+6lzYtezmIYNnu8
	FtxvzB39ngVlTg4x4KjmoapXDVzjfg1IRpQ9qh/6gPKqS8JYNLObez9i53q6xjMLjckKpyrbU/l
	2UL4nT3TpFJeaX35KVz8GSneqWM6x/Hw=
X-Gm-Gg: AZFdTZcq4sPHexsGRJvLaUrCqIKcxn/CK62XlQLNAJK4OgOld54iEuCBxA+BBj3rqf3
	z3fwCy2hQJY9OnSEHznX+xlXJHhn/uXzttc6v5Dnjl31SZ3t9CoH08r8TzCRzjOMkRQkA/4Nbhu
	wx6JMd8CfiLaX/viqL9uFpn7SOJHDMVZrNqhURzJf6fMrGMb5j7nJHxD34aDg8R57MU+K85D7yk
	TM4WTC8nbAjK/M0murS5QyRjRdwGyvT+1DmpCU0mhLUjvAMCFP+a3+kY7uIfFCGnPJW3/Q8L4Vt
	EtZlJzimu5Tw3Zy2/oMonX6OYghbzOSdHshUByD+UZIMZD9V43t2zl8mqhp0XCIntZdNOcOLtXH
	zvgAbCM+TusgzMp6M0qtJFDe5ZTPM4rl31M365EaCKCuhHhRBtSsdfe80
X-Received: by 2002:a05:6820:c746:b0:71e:17e:50cc with SMTP id
 006d021491bc7-73ac6d3581amr1677164eaf.67.1797955796674; Tue, 22 Dec 2026
 08:09:56 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:56 -0800
In-Reply-To: <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
 <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com> <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:56 -0800
X-Gm-Features: Aa3M54rxedAhtwNLBty6ItTza955OMhH8VezGc03ft6r4GZ78sEsbbUOOVpENgU
Message-ID: <CANiBRxePiDPhM73EN3XRJhQcDhQO-gEe63y5mrcnWqSKTpZrNA@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
To: krzk@kernel.org
Cc: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
	bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
	cw00.choi@samsung.com, conor+dt@kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> I do not understand last sentence. How could you even change any IDs?
> What is it about?

I was referring to appending IDs after the existing ones. That is
already required by the DT ABI. The sentence suggested a change to
existing IDs and I removed it. No existing ID is renumbered.

> Please rebase on https://patch.msgid.link/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

I applied the four patches from that series, in order, on top of
v7.4-rc7 and based v4 on the result. The header only adds the new
IDs. The counts use CLKS_NR_PERIS and CLKS_NR_AUD in the driver.
I should have replied here before posting v4. Conor has since Acked
v4 3/4, and I'm holding a local v5 draft (which also completes the
CMU_TOPC suspend save list and fixes the CLK_OF_DECLARE comment)
until review settles.

Best regards,
Jiang Tianyou
