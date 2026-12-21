Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830450;
	b=l/Ka1PtIokappwEWee9pe3b9wQvTOW7ZX8qiTLKEQ7cIBiQGVF3FgM8rStvI8AGtbFgZ
	 h7K297EBb5HAC7JBPrckLXyDjYVp+TpLhEUnbExrBlgjIk8SX9rS8Xlc8LKYdXZslpUl9
	 API2AVWRthZ58MftHzgjYvMBFm944wRmUZwgCYa5Jv77KI2k8H/frmA1ndz/d9qFZ/ee7
	 a+hOPWHD8yW7B1CLQyKlBp0nD9m0s4fwCJnC+fOsR/BEbfE0QkDk2J6avhoCEXE7NUHPG
	 vyacR2BdUOGzDazziqjmWuyDfrEDYPYCEHqlKsvyiwDARkW0XJgB41vdmCmwz1ao4jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KqZ/3s47mKnEJYvB57EdKfP9XujGWhP3W2Adis+2K+8=;
	b=Bz7UX85awMv/fdMEHZ4UFFdesyPHvXN9KiY63hOuFKEdKHVlp5O0U5kLoRFSvDu3sId1
	 6OaBRoF+6didfMqJMZx+rtdG3I1LQ1sAyL8Faj10Fs/L3EsPJNxpohmXeOoo/bKBVgGSk
	 +3xzu92xS/60EgQxlvdwcjXJ49eacwsZYxSdeHQczWrtJwfZtniOyqc5cDj2h5BoMW4Iq
	 MZwNoK2yZSbh66gPgTQE05gtns1kKOrU3DbvcjOGk9agf1qLUzQTqusCMzVXq0IA8tej1
	 7jWTtq1UFNUSMGAthAsQQYvwpbdUACowfFPx/SOoCOqFBQntZ1j7r38svEXv92l21xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diCKmUEp;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD37606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diCKmUEp
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9531952eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 21:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830449; x=1798435249; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KqZ/3s47mKnEJYvB57EdKfP9XujGWhP3W2Adis+2K+8=;
        b=diCKmUEpN/Tq7IKq5HebJjdPS2H+Kwgp0EuHF7+sfLB4Nh6H1nQtycKaiYNOC2u0ni
         dvMoB+W/fSzAGydKPh2rlCKQWCdnn2CGCmiYlnotqaAOUdxy4E5//NvSAc7zwu6ttF23
         DJg9dmL+Q44etPOZXNXoA4MRj4OEdH3u7I+iiRYJ/+N4YEFfC0Sr2AEdPCSwFZ2lesFH
         b8x31BaUK2MiMPhZ8bI49glcN/XvWxTy2MxSj0KiGWWOSN4zNJ21r/6041yqOUUnidJX
         pxtohkWQ9JuBiQIacLmRBZW490Hqih9pbGpuW6nG4OwRcL0QrKznNTa1Lye/pyovDd9P
         tiwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830449; x=1798435249;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqZ/3s47mKnEJYvB57EdKfP9XujGWhP3W2Adis+2K+8=;
        b=Y4FD3ouFxyE7eiT7H+X9H7BThpruqxfxgQLK5Ce906DYu2WRA6/5mdyal4x0mCGFOz
         LBPmOg8xyTHRPPmGtYMGieElgiiTaC3BF5v6cpnayJiFC2uvsJW0znx6K2i0mgUaW4pi
         l4VDitce/ZKp4YJrwas2QffIeA983nogIbMfXFygPkTC2A8QXMfQWRGpANXEk22ERdOG
         zyG3+iN33L4b3j8bHyANkJD3SxR4Z8zikWRrwBAJmWGVgv9fsnXvAUYZwghUnFB9fBpW
         jUfp/QOQJfCmD+pZa17gy8yY0XzbC19GCuEsWWGFLFATkTxIrZxMlH7EoLL63AhuCH3V
         dktw==
X-Forwarded-Encrypted: i=1; AL+hErEOITgt/a1SgN0iiE4wyPujQtL8RSh5GNzA6kroHS922dpwDM0Y45NJtalTirXAFVKr99mdocxPL8GK@vger.kernel.org
X-Gm-Message-State: AB4q+uF8zJq+YiMqc+qjj0w7CZqCJYn6954ELSGiJ9dGDdqvsgxPH+4B
	gcp/Nr2dQWRtJB8JSM81D9i+ibvgpOllnAekiS/fCqmC4L+LrNsRilo6yVjdjg==
X-Gm-Gg: AZFdTZfQt01QVUEqBfqoJE5BjE6BdcFMOSksWIorUSXPsG98g6pyr7aKnvrVLdBdhyj
	EGm3w4tnhUxn0B05V6JzyXBeeBjUmaPiiHE8LC6Ui7HpKsIInjs8JV04tn9Di1mBXXaSHoj+C97
	AmFXG9HojzGXIveXVgF/sPakrTT/CkR0NTDjZxg52mvlEIgQjkbAts7HhoDn40G460lJgF8vQew
	K0h2dRyiIUCeWtIG1VEd8+SRX5PQJkjGAehdoSQxaI79ZTrpWLoECjWFJnTh3RdGx98LAdLDiD9
	XF2e22aEfZaF2XotVlZtIUuNs7bRe2lVEWzq26bQ+ve5eCvHIK+DjdGHpq6Ak55Pf7q0rvHEW3O
	e5iv9AaAWoyZ4XZdhzgypJq+dDOerGOhtnK2vdPICzTezkF5W58nl/AjLSjv1ef5MuoWCd7RQ/9
	7mKliZ3EKUGZ5ySrWCxInoNMNgQRVzr3vT4byVEkFhm3DIQDil0tGPvJEa3JsdJTWBIa/7zji3b
	mmKREyRpnY3SBxG+g55HxYTfQlMuNkDFV9s6w5TFDyL36bQizpADs7GYAbVymJpJuK+rnAd78Rk
	OL3iD8qHPB7XGyALi98zc9SCKmakDF1QTujGkAvM4cNrLZgRPcGy9+L1ZRztgoWOy+OLYmkOQwJ
	MHcI5vY2FoqlybFaq
X-Received: by 2002:a05:7300:578d:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a9cfd8ff9mr9049966eec.31.1797830449390;
        Sun, 20 Dec 2026 21:20:49 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20968186eec.3.2026.12.20.21.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:20:48 -0800 (PST)
Date: Sun, 20 Dec 2026 21:20:46 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: jiangtianyou189@gmail.com
Cc: conor+dt@kernel.org, stephan@gerhold.net, krzk+dt@kernel.org, 
	robh@kernel.org, devicetree@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Input: tm2-touchkey - add Samsung Galaxy S6
 (zeroflte) support
Message-ID: <ayi3Hisa8TIbLTO6@google.com>
References: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>

On Sun, Dec 20, 2026 at 09:05:03AM +0000, Jiang Tianyou via B4 Relay wrote:
> The Galaxy S6 touchkey controller reports two-bit events per key in
> register 0x03. It shares the TM2 power sequence but has no TM2 LED
> command interface.
> 
> Changes in v3
> - Drop the private key state and suspend-time release loop as suggested
>   by Dmitry Torokhov. The input core takes care of both.
> - Keep the binding unchanged and carry Conor Dooley's Acked-by.
> - Rebase on v7.4-rc7.
> 
> Previous revision
> https://lore.kernel.org/r/20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com
> 
> Changes in v2
> - Ignore the reserved two-bit value 0b11 and emit a sync event only
>   when the controller reported a valid press or release.
> 
> OpenAI Codex assisted with the v3 revision and local validation.
> This revision has not been tested on hardware.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

Applied the lot, thank you.

-- 
Dmitry
