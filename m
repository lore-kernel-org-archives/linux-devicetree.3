Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221836;
	b=WdOc2pZWMpqyRc6lNFSShO8IflAxyayJwQ8LhU/+AMQ2XxCn5dalwgfba4Kx0CgmvQRL
	 UQv3vSZDS54gi7U1wcgVy4EylL8LPxwd/i6Bp2sGlBBQvVGxC+ChIz5fkF0t00hL019A5
	 karSes7iQbtAEykEj1dkQANeYbL3xUqQ3lWuzL1lOrW4+pPIpiWhbR0LFW/hsetkgwoAl
	 txOjsvoxnoVhfoZFzMrilIi2UiOpvjci2vBDPW7i73HoI555aicRpbNgNOx4Gyp7Wrzuq
	 vilP70ZFuUQXrpWRPiltSKhdMFZqIeiLpu1ALHBG0gFrZcfoi0bJfF1EsaWuqjtkmyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
	b=wny7l0GF5m9WDQ31Z3UfoMLu5Ot2CCeD3TgxTs8VxJyedYHMVlzC21D6IpXnQvN0o5Au
	 Zcgb191+PmFgxG3pWznr653o3Hx0C/xYelPJUMAasyvUDekiKx/DZ+ZcvWlQQx0bzyUhP
	 7dF6Mge0np/tO040fF9u3tiCvPHdJscY39eWe7+Y6DXOHrAk8mChHAl7UpQXQRZJgQA1k
	 IZS4JayTrvJ/XfDNZbFl6J8AKbtLXxXdAm/jmxXm79zdFmGK9zGH18GOydLbmrDzWFa0u
	 X3fEWN8IDj/JR8TT8RLKxL2B4g3QbDysFSf/WMmffWaNSW36TYI5LartdI+JjfxZEVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B87606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B87606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b32daac9d7so75032767b3.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221835; cv=none;
        d=google.com; s=arc-20260327;
        b=AMbMp2EGSrR9OLJzMA+dgp988SQNraGkEsxBIS4e3Pjy1YY0lKU4PgEvSZugL1SbCD
         84KaH9hbJg9HZgXZdHs8ZqHQEl383Ii4BruwfsoP6zrKUKJrcRWfe7TUY9cfJQuGr75R
         jzKfscEuIsXsR2+jcbt4BGeSt0BO/xfiG3q72L3dwEZeqIlVxM+UfFdB9qeCHRyXSU2l
         ZsLvGzLJPlx+8Vkc0CuWDUKya+sxd0bAT74A4SGApZYXCjNdInKDfwiDIYfOK7sIXDBf
         uMJjox3LN06N0JrKJSGvdu6SD6aB8WsegTKPBlfBDdoiU0xCLC8J45V19kQya/8yoqQG
         +1gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        fh=UocjC6VNRxWpb+DAw5w3chxZ5EgRcBnwD8chyHoagT0=;
        b=LyGw+dpTvg3zQzgYPkV2KiDXfgXYgIzuvRgiNeXOqfEW+K5kfE16uLE0/RtpQSTOfP
         8kPPs+TYVQEATEaEYTwhjoU/CuRS2L2rI/H7RSYb429CD9tDlmmRQMx6evnKPjuyZkWv
         z0LscIzv2fgiqss8//7OlcnA5niE0jtnyeX8ulaTtU8GXMAzNfOQMkiy6gbbQ2f9CtBJ
         5CH2+91YBReF2YrmSHZfqM/olpb3pDnUlT8Lqy5w9+IMB01YVskwxaMJ4aUlhbqg/Omp
         KtI+sWCQtBviR2y2h/Rk8oba0PiJ2CSxY8mcBOO7VhYoUse6OkmyVxLnE7cboiyQHGbY
         +HVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221835; x=1796826635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=J1fpv+Dnf8p63lqAgQIQz+xk7QaQm24ikQ9laP39tFOMy7wvsx2X1rj72HO7KLbhfA
         HMTNXPq2Dsl8Gva7Aqr42r+X+gl894J2H6ZZA/PjQImyAlxW3H9a5ZIoOYlmUQnVN5GI
         xOjpmbF+DY7+sM94sjpfeoSmnm7p3voAv/9iyYY9bUB9RkLhpHvVQzRtToObx5N+HrDA
         nCxDjSYx9TgeHFlYjOt1jppI1ksAomJng/bylSWs9Uvng4WR++SkH/S5ii4qhmCFRHP5
         aRqDz2X0scmi7bOBlpBRHqxCp5s9PuW0tbY6k10XH6bTBH4DXkeebieK5HkNbRriEvYG
         cVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221835; x=1796826635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=HmznpRq4ChjoWK6BQkSlwX+BrBQkGjckQZzDTbxDL1bSUCQMTbshlVgb+foi7C/UFR
         wpIInyaiHpkDPbFU3hZr1KnK7qYHboKW3K1BYoPL4FFbXePCTlcE2sWWwa9IjiEKtXOI
         QfnDTSuY2Oj2+x84rJxGDWVo3ebXw8z+R5dieB/Y2ntVGgupna6vi7/I43gEGKIZUXAn
         1p3x2GTEdODC2EZf4ZJ7PZaEbCBZ3CcK11/NIS1a3pgxlhXETaqCLz2RVW/LzuiOUhDz
         kPcjuqnvtNbcPBNhgGnjZPhxI2VTRK2S+Q5f7MpWm+LBoZAsp81GYCe1e1NtgKpF3u/9
         CMIw==
X-Forwarded-Encrypted: i=1; AL+hErHAlO0Tg9k2JkTCU8ki3Ys1LglZ9QLo2LfWCS0WpmcYpuIuPmrwhgQFjGngsQoShhkp+BemdCLNo/M7@vger.kernel.org
X-Gm-Message-State: APuU4Z/DCYe2QAv734O78Aqt629aSBSN/Ymt0CU398V/TwGw9z7ZvW40
	+3qov1CGFMSN1W2BjHp0yMuPvkk3vIgpNnOYdbkTF2llbpUJOF4jOdgVc7dRPIqM20rNpPyfPH6
	miA5Nk5+qjeExvusAgI1nYxbj5VMa5hM=
X-Gm-Gg: AZFdTZfHRugQJG/pQ7PGaYhOgA20uu1ZWACFb7ciIiyjxtXFGBYIlYDRb6Go3JR7iQm
	8Y+qaUe/fcdbgyptxlpw/4xwaMNYSFvfBTqEs2Jfs7bG3woLjCYlXURDqoAi6JENvvO0w4JnLyT
	ac6/YKQBAiGESADsfTF1r8Ow6spopuYlEL6AyEhnImZ/j3PTDOY0gFiFqxHPCh1tKiAAwHXOXzm
	nWPVaqV67QzMkYXLWiGXf6YuPWvBkDTRYve0zKN06b7lWMEXkgSCoRXnzyNF9OLail5hnohvjTt
	1oEcZeCTvGyoECRl9rde0kx7XOCyh8roB3UbizGpRCFe++QIVM+Yu0ZkyPDsfqf4PlF+2KaE4pO
	tVmO/vFmfgWQJmqdFsW2LSCzF2kmaORE1bGXMllU=
X-Received: by 2002:a05:690c:f16:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b518ec3105mr168389917b3.15.1796221835276; Wed, 02 Dec 2026
 06:30:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net> <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Wed, 2 Dec 2026 23:30:23 +0900
X-Gm-Features: Aa3M54q4BeEZvjWvSPE9yEbjNHP0kNFQ_mcRgxaAYV9r1pD-6MABm-BzD4Iqhc0
Message-ID: <CAKbEznuB_nMQPvFM3surM8+0gaJGYypW6BNrmfqWc--piG9Kug@mail.gmail.com>
Subject: Re: [PATCH v4 08/14] accel/thames: Add IOCTLs for job creation and submission
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, Randolph Sapp <rs@ti.com>, 
	Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Tero Kristo <kristo@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, linux-remoteproc@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tomeu,

On Sun, Nov 29, 2026 at 8:37=E2=80=AFPM Tomeu Vizoso <tomeu@tomeuvizoso.net=
> wrote:

> +/**
> + * struct drm_thames_job_submit - Arguments passed to DRM_IOCTL_THAMES_J=
OB_SUBMIT
> + *
> + * A submission is an ordered array of Jobs, so a sequence of Dispatches=
 is
> + * one call.  The Jobs a client submits run in the order it submits them=
,
> + * across calls, and a Job submitted again while an earlier submission o=
f
> + * it is in flight runs after that one.  Jobs of different clients have =
no
> + * order between them.

IIUC, as all jobs of a client run in submission order, even across
calls, its independent jobs can't run concurrently on the two C7x cores
of the J722S: each one still waits for the job submitted before it. Is
this intended?

I sent a patch for rocket that runs such jobs in parallel. It takes the
dependencies from the BOs each job reads and writes, and runs the
independent branches of models such as inception on different cores:

    https://lore.kernel.org/dri-devel/20261202100555.3122236-1-gye976@gmail=
.com/

If it isn't intended, how about giving each job a list of syncs to wait
on (like panthor's queue submit), and ordering the jobs by those
dependencies instead of by submission order?

--=20
Thanks,
Gyeyoung
