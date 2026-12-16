Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393845;
	b=pB8pT+CdyOqZPQ7Rf40pivSvfVfnHT0L7Ygu3H82TNXmXE62I8lZeuo2la9C1AYbO76V
	 bzK+ySuIG4+4mRRc6FhGLNUo08boHoPi6nGdXt11LwNOhdP+t0DB7nLWI01LxayzVwl3l
	 FSimgE58mQ3lf/0DcJz4Shvg/7PQrbM84j5G4SiGbuD9q3uGD/8DvF50zpxbcCQOGhHv8
	 ajC082QgRjtm/Ohp6wFmwk6/8CHPFb+TAyvkOMa3DOZb8KIjJjsGWXcBTNbyzsN/8Zl1z
	 j+G6TUJ/9cYwi6R0QUFQHABuien3EiyrGPuB110AC9qt6nqzoKTJ+vJNTWTlCvyQeWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
	b=Xz9kDGrUBlluHmQ3yMvINZSmOYyfTHDJB1Q/wt/2oCt0Nw23LkyCOgdGVoF7QwHAJJBW
	 +/VA0d6tckjNJFPsJCyFX3zePzPPhjMCVGLFABoW9dPf7s1W2yjqpA3IqqPROjfhE7NtL
	 4FeGiIfJ9gFKSNG95gwvOOrQYUe8+N3YNLAXXG+JWYdApvo75inFPWNZ1yHALHuuF0qIE
	 0tn1eGmvWXwcvDSUn6+/DNU6jpv0OJWHEKS0FmLDI+D0IN9DGghthE+UtDXAS1QMu/pjF
	 9Z7jmjjGg8BGFXZWcZJAXAXGZNBR2seQ+eZYzRLbBvs24ZnziJhT3/1Jv2lN6jWoN4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJciBczI;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AAB606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJciBczI
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-71bc47a6759so317502eaf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 20:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393844; x=1797998644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
        b=GJciBczIfoWFcJYa+8wQHsjzskumGzXj0UTaiw+AxmvYwAAtRPNGtKyUwy5h9z8FDa
         iwHhqbh6l7KVryfOUGJqNlDJ3rYj/KZwBeN7eb/lxNlUd54xcODIwJXz3crC2rMi07xY
         ysRpv68qCctEKcxT/K9i2WZnj+29YQ3VA4C9jnRnXOONsDvTvwNhSwYbB2yGpyjWbhuT
         Z9hF2zpaoAK9Bi7uHrvIdrl348mOxeJs/88WlD7w4LymTC4fiCn0DlyW8F3nkOJRoRhH
         Q2FArlIaiexIKxmCHq1CGfZdNsYQh95Xh1V0ZrBX8UIOshVGTmeeMxq4OmRMIfb144pQ
         z5kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393844; x=1797998644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
        b=rtSSvAImBQPP3xFTv1uN+66+T7JOoIvl3DpsPrL0df1I5hvfndzfEG6A32RfdZ1AJg
         4n41YEgglGSmrJMKQgEnwIfW6xyiQuuiQh30PAo9FyRy8hfqaJNjFaG6STdj7nP1JbJI
         NRrp+RRQ2wRv1Qw7Qnp2I521USsl5weMFf9UWvO83ER3MmPHsCwvj6jaleXMBT89g4oU
         Avulunlt996TFYUBiTZdqi2IpihhpP+Nxk1mIH+nfDJaT8Zh3KRXM+2Y3SYJZFmvIJTS
         709HKU9TLm6U2LDL6mnT2yp6ibyjLEUWaEJ4ZiFX8K8EAdhJYfhUbXKKnhf2sll7qfjo
         8/JA==
X-Forwarded-Encrypted: i=1; AL+hErHS4EJj2fgwiG+Q191UzwTZL62XtdEZp7Gyl16KbX6yVLLy/33K1msFdJlYqS8rmAebkOIN1HifSO6j@vger.kernel.org
X-Gm-Message-State: AB4q+uFyY6DuZNbhypPuWDeedlf3OP2Hj5ED1CMITlTEjun45iqbpJ7D
	BDKO4G0/ppLHs3jcLm814np3wC3ypjf/5tE/a55oyDV4A8XICZzMAl2U
X-Gm-Gg: AZFdTZdAzfU7ce2gT8wLKu/sheNNATwHjlXZ1IB8GUtnp6myvv5x/byvWj++yKGR17F
	RbxJcnuv6GJyWZ8HftrhcbTqYwkAnb13jsyezKtG3HbHEVOwJ9Ebu0u4CQwhz3jgRCjz3pzuWp2
	jIY/lm+RBrs8l8RD24g4L4x8uTfxjyz6hdOSSVK3quNugcsh1fpcXjoqSb1AeTBim6qKFgr3vAH
	kDlju0ritjMMmyWu8Px6HeAlTBdXqOTPXiET/LMNxOgGV7/8/kLYar7ut8CDCLohGgo8gHBkMOn
	FR6zgcZb+6zE46xYp1yCAUcmaew5x028Xw/zWfPTy6WVZTowVQ/lFE+0OLqdNXxrUWH8UgFQgvt
	d5ra/ElSCa4L+5Iq7raBQYinaqbiqbfI2PoDilhU/EZ40hQ5H1DnF4xaEROSbB3CzB2Rh5PuQQ1
	tElXPxLYMgA2gsrQ3T2XGAJLDNwn9Jcut3HiI1I6dX/6Blp4my16KPI4zlZGgaFLlgeK7dVFNbo
	GY2d5kdAFkVsLSNNeoXeGFvbs4nX4PqX80CqyNJa9zFbXUMWSkV8wEAhkYeTBeJsKW2cb2lGGfB
	8zu+QEi7cKbxc0c8pzJZzccdkEGlI24i5lCBrC6MJZbWlpFocwSXpcKiYqW8Lttndmw=
X-Received: by 2002:a4a:d84e:0:b0:6e5:5dc5:14e8 with SMTP id 006d021491bc7-71ff80b15bdmr647174eaf.86.1797393844434;
        Tue, 15 Dec 2026 20:04:04 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::d500? ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3571453fac.13.2026.12.15.20.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 20:04:03 -0800 (PST)
Message-ID: <42f6417c-112a-441c-bf78-bbdd91393b90@gmail.com>
Date: Tue, 15 Dec 2026 22:04:00 -0600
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
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
To: Akari Tsuyukusa <akkun11.open@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: bmasney+clk@redhat.com, conor+dt@kernel.org, devicetree@vger.kernel.org,
 jbrunet+clk@baylibre.com, krzk+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
 matthias.bgg@gmail.com, miles.chen@mediatek.com, robh@kernel.org,
 sboyd@kernel.org, wenst@chromium.org
References: <20261129014745.3375923-15-akkun11.open@gmail.com>
 <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
 <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 12:10 PM, Akari Tsuyukusa wrote:
> Thank you very much!
> I've added your Tested-by tag to my tree for v2.
>
> Best regards,
> Akari

Thank you Akari. If you're not planning on changing this patch in your 
v2, I'd like to ask Angelo if they could take this [1] with the rest of 
the 7.5 clk changes, or as an early fix for -rc1.

The infracfg conversion it fixes is in clk-next through 
mtk-clk-for-v7.5-v2, but without this patch, every MT8173 board writes 
one entry past the clock array at boot (KASAN crashes it), and loses 
cpufreq entirely, on the A53s as well as the A72s, as in my test earlier 
in the thread [2].

(Link below for easier discovery, since I'm replying to a reply of a 
reply :p)

[1] 
https://lore.kernel.org/all/20261129014745.3375923-15-akkun11.open@gmail.com/
[2] 
https://lore.kernel.org/all/f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com/

Best regards,
Ryan Brue
