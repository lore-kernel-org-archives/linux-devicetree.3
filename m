Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798084026;
	b=CenJ0nwf+x9hdoX1E+fA5oy63HTHTjn9YijQIHcsSnxgww8e1/6ojH92AVHlaREv03Qw
	 zwq9aauNOwab12gAMy4YXRjvwqfxHiaOpnedJlk4/4Fl/kUNaNRJEIVwb9otcfMatFhJ7
	 wvByVO26Ko+8WhrToBLx0apbVWO8iyQS7pMUAPqk4w/sgbf9ygerCdhbLt9Sgql3aZLD0
	 KyVz4Ic93gHLtb6vpWJYznt7nR+T2TJ55KZxeC/40fKjQVGOgqD/YbdHzBoGKZVI3nitb
	 M3orctRiS/YMi5mWA/FzGkhRQIqzYZeRWgdnZyqe3t242OR+jR/XV25Zgz8/V+ydOjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
	b=vbBZRKIvqok5HqORDX0Va0uwtV6UnG2Nk9LpR9gzsWZiaLwcAXE4cSr7SppqA2aS7N02
	 8dNZz1uKxVoxbJm2Ugos0O6Cz9ftaz7lOAHJ4q4aKwmOBCF5OXoMhDtBFosahcZZVc/oo
	 qMezXRisanw9L+lLTK6rnXwC4BAm4x6lNW8JDiRUbSEpPIWodiPEyGy0HyCqAKI5Uu97Z
	 GkfKnY1fRC5qtibLcTwAmqsI41c8JlQ/BlbPuWq470Vvo1BJWq22xrDCLLd2ZsfKHmF8w
	 LK6DPg4lxyEjo8x8FMCqcEooLlmCtKbpt7djaxJ5UUHp6hM2dssucdP1OTZTlliIW8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=enser.io;
	spf=none smtp.mailfrom=enser.io;
	dkim=pass header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jCOOWBw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A66D606A334
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A66D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=enser.io
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=enser.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jCOOWBw5
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680b4b18441so270675d50.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 19:47:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798084025; cv=none;
        d=google.com; s=arc-20260327;
        b=QyA//VpPGmC0YhSMEgANFM6IQtPUFbMomr/eM7ybl5zrftyJ9kcBHuhCfXVWJeKJcg
         obyXOux+rPVLPEaIseQNMKuJ1JReWcV/I0fB318qlQJWLHJGwqrEU+fPYtD5vTWubMrd
         mfYe+CSYFWZs1AATDTT61ZnOw2/mw10ipiaXDeI9ZjcmiuZRs/t2dzF0yj6pQ76pc2td
         +Z+PRjIncAovEc4WCSNwtFxpFoRMiHn4w0AcoBKXnBa3iLwKkrjG2vwP1TMAShLkgyib
         kTIvkw7R1VJZAFAsSHqp7lCB9NTopl8f2MQCWyZUY19tMb8/1rd6k24RB2B+y0oPKAr9
         zgjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        fh=N+d/2FD8ZF7OVyfinVaBT4Nsg/x+TOqfZvTO66PEx3Y=;
        b=V9PXHN5HOKNugkvkPISWqfT5V19QYxt9TPMGGmjlhjreSkh0U9Ggq7pastxq4jShNu
         Bx1jVgWUhjqpTXAHGYLw4HOzdMKyzXKgoDbx9Zk5fcDSi6vY/HqqrvZxwNpHEZvZwOcU
         z89gTaYQG5PyZDvMEQdcnt7+qLG2Vvg5I2Dy0Q3IEkHQo9o0RhpoJ4R84IuTHpFLVig7
         YpAi2wmTYNTVv0yCzXr6DczwxrUANTuOidwFRKQ67xn3ENfANNrsS5q9qbDyZNqjZfY+
         zeiHwAT6EKGuNUrlTQdKR0bB5fxUJZNuIMQbrPz3MAeHYM7VrwS2JdDl1oU2NO2CnVHx
         JfAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1798084025; x=1798688825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        b=jCOOWBw54gZsM7pquCc6GUS9tBnjNr0vuBtynJN5EzXa9CG/CWpzsI1+s3wL4oVgwQ
         4WrQGqMB8/X7HUl9ieh1V5JkrVj6JTaFWC/mmQQ//Ml/IPGvSkQ8apemq5Ii53+RbTAC
         IkvfpQavfDsHdEOZDZWtb1HYMci3TeRlMLwzlfyVFzbJsMl7Lzk9/vK8U5efLl5kBYUA
         NXIe2wncmHcHg1dR9mwGLgNPsYtcoC+dFzaODTAApttRoUSxIP37er2rtGFOJpyy9i79
         2Gznbf3pDVA7FGLlyFviT+duma35oxnWMOzYWG45VxVN6W+RF3Xkwt++jZeIyC+w09Yg
         gyDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084025; x=1798688825;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        b=QwuTn8FaWnUK9RLR11bZXJ7SzEpKz/od6vCfXn02IhkL3qq5pbBtxWEdrk0BABa4da
         bL5ZStNQKCoUXn2aaZl/06ADBu+Lb2SMyZUeAyAcbXSwjeRXWlWaGrwJpxxmz4yu86Sm
         a/uoYg1F98mBr8OQa2SA5aMUUS1vUhOpPhNKbMQNBUmJ14/tKE3mZs6bj3sEktUWZMTJ
         3vFvUDcrdExJAa+V/Qw0jj5JKHdRzHYe7Th92/Afo1BR+NKNdDdqnW/ZWUixLQTz3DMq
         Cc86G7Jky0NdNbEOSw4vyY4cOiiDjo+oWELG/n9FifHMlNX7MXd9GH3ksAbkXcI6QzgJ
         oTcg==
X-Forwarded-Encrypted: i=1; AL+hErE7MZLXxqA2oZ6+AtRcyq+cg2gG76ejD3mv5sWY7km8VATGvsv4+M8aMWOySmYqGLpTgpqxcMhJGt80@vger.kernel.org
X-Gm-Message-State: AB4q+uFV9NrAqnSkA6njcXM7Gg8VPO5VKrwanJ6NB6SgXDr5MS9u2XXd
	UAodtH9FUb/PKjcaoKulsZmXLWZm5bRnqP1v8sljcTOvEH1/8w9QA1I248SXyWHrDu3xGNIPkNR
	H/ioZ3ujntRafZylEuAp40p7M0ubrUTUIUOqMdQfuyw==
X-Gm-Gg: AZFdTZePH5tsW4/cBcGOy0YA4yGJEXUb0Nv76LWX6loPACa8k6RAHKDlLoZtX31DDbx
	z09nI26mq0fnhQD0oYRI/nRiXcYHLeuzf9fkYkNLGMeP65eXTt6x6gy/8u7vGDm88TUkcHxrvXP
	Ve5MxEVtvBpq7/JzN0s673Jt3OsrffyCesD2cgQh/K1u31aEL4ericITapBGGl+7hLz/Hwzfcst
	Cf6ZXeKZNFMOjApwDTlkIFFeSD16CkQGGaJMpZW/9ikdL9Z9Hnqck6CAFlMY8mqMK4n+G4HsLyA
	CuixFnJYN6IQSkgWJ4dKFgayofzUJXydZovlNlhakspVenhDeM0fzouuN0j8Y7sZExTcSlG3b8/
	6HDtaGaPBsVXXQMVmdcwEErQirz/XUm8a2YftytRf3M8712kEVdkejGR8nw==
X-Received: by 2002:a05:690e:4411:b0:682:af8:b44d with SMTP id
 956f58d0204a3-6820eb81267mr3102328d50.5.1798084025632; Wed, 23 Dec 2026
 19:47:05 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
 <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
In-Reply-To: <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
From: Erik Peterson <emcp@enser.io>
Date: Wed, 23 Dec 2026 19:46:54 -0800
X-Gm-Features: Aa3M54pvYt3YBjdm4G7VfkqVu8NBhYVB-_M5zAOnvx56f3grjuoBZdlxP1ylV98
Message-ID: <CAOY-3nDXGzxZVAJDKKxk25P+XAvS5xi134M8qng27YhcqCYRQA@mail.gmail.com>
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on MSM8974
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, ulfh@kernel.org, luca.weiss@fairphone.com, 
	iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, m.szczepaniak.000@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 5:46=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Tue, Dec 22, 2026 at 04:08:06PM -0800, EMCP333 wrote:
> > Hi Dmitry,
> >
> > I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
> > with next-20261221, your a3xx CP series v2, the GPU enabled in the
> > hammerhead DT, and some unrelated Nexus 5 fixes.
>
> Thanks for the test.
>
> >
> > Display works: the DSI panel comes up with fbcon and a Wayland
> > session, and it survives s2idle (with an mdp5 resume fix, sent
> > separately).
> >
> > The GPU works through its SMMU, but hangs under load. 30 second rounds
> > of glmark2-es2-wayland at 800x600:
> >
> >   glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
> >   glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
> >   glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)
> >
> > The GPU SMMU reported faults on two occasions, each followed by a hang
> > 3 to 5 s later. The first one:
> >
> >   [ 1142.074228] *** fault: iova=3D         6fefc00, flags=3D0
> >   [ 1142.074285] *** fault: iova=3D         6df9640, flags=3D0
> >   [ 1144.944635] hangcheck detected gpu lockup rb 0!
>
> Please make sure that you use the latest Mesa, there have been several
> important fixes for a3xx in the last few months.

The runs in the table used Mesa 26.3.2. One correction: in longer runs
most of the SMMU faults came about 1 s after a hang recovery, not before
the hang, so they may be a result of it and not the cause.

Thank you,
Erik Peterson
