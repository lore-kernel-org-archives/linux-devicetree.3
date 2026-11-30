Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042437;
	b=xSkiWBj3ebq51ROeGYD8An40hxGDsN4HIUDIodlsGTFdHE7f2FNqhwBIipzTSu+kjBhC
	 W4cXan002Wb1p0hgXhOrKm+oIB/kcuFb+sBKo0ETDFO/p0Qv+q0XMTSWDCVl67/dhqEfj
	 JvPUKfvYVGg+cFoNpqEQD8zhm/KmDcIMY4SlBtIK0jHGzkpVaJdUCGyjyUv/Amk8GMaOm
	 jSgHyOpAZFyKWP+0KjXoGCTc7XLKJ1m7LI4ifMmMFdfmqaxUy/ZtXfP0RqxvGMSrbuSbi
	 3xtmIHoHJfoGqcJe4FuWuRSMv98t/SqLwo9gGcvUiC7ej+5cUSoG76lTX0j2QzteWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H64IyL5CGMKncPnKe8wFoFvZ3XJpdGWo3ZYf7M+4PbE=;
	b=QGG1qgxiCpCDr1LQlsFU/8NCmfs1gVFeVBSxsYT++2i3icDVR2UEkXpUnPFR8fPqrHq3
	 e7JkXZqKFjthJKV+XMCmbmpud+eaWfOQ66IUfHo+lw+yy4Vv8vqXn+cAsLIq5yqilhfe+
	 yo3MsOgU3fh97oWiPkavUehnFtlu5px1nJA7Ld8j4Ubf+MW+Us3629tqDjVuT1kBNmMDA
	 isAAoCKAb/qW862Yc41HNSmjipwlTFSKrP0cTLLMioFkIEz2biJa03ZWEPzcgOLoQCFS/
	 mznFp3/wA8SgUypzUDUGiyr8Raqk4THfdu0EWuR+D95vaK/70yKf/pmvhtfs8eO7A3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="ImRd/84t";
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CCA606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CCA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ImRd/84t
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4cd576f2aso73152367b3.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796042435; x=1796647235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H64IyL5CGMKncPnKe8wFoFvZ3XJpdGWo3ZYf7M+4PbE=;
        b=ImRd/84t2wv1cUcSizQpDgsdttlkRJwEq8/P3rloKSmVKTxumbbiIIAy2daSBcHBdv
         o70O2plMjRX+nrWcVuAhQxrMWBABE4f6x7zjfZEJoR/Z96iYR9mqUt2gsh5OXbIpziDr
         eWEeF4fJ/FBihBI4lXyq1ZRxRn6cyWuhDVlcaTegzNDqW73PHveefqi814qNbqX/VC5R
         edbilY5eK1NHgUpguZHUqhMHOCl9WYcdkYSWLeeb6vVommTaLjZIorbH43GivkFL5y0p
         IhRIpURw1oyJqiSSTfSk/3oq3KMP4U6s3GsUSa9exzLw6HELAVIlBcLi0hMH+iYTMtvk
         ZQMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042435; x=1796647235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H64IyL5CGMKncPnKe8wFoFvZ3XJpdGWo3ZYf7M+4PbE=;
        b=xFXwIpMYZ33h58QuAIxDzeiXQiXZsGAdInm+ZbypYl21PTolSvjAAXEEuc3+yrxASf
         npWPk+iMlYohZ1V8QiVTrU1vDSUXiNz2h+hL0ymojUVZ4AbYbOn/3XZfpYx5MLfWuNCY
         xiSs9ku+eezQvTYsIxzdeNjqF4X/rhqOKDF/ySZ8nM7LBx6bM5uqsq6EADLvNP4pIrIZ
         6QId9YAJ1q9Nrkfz962ZCCY6WcNc5tCvEVJRNRg8SIuLPh60ynLn6vbffoQkBwDgNayE
         DQBHPiBNmDaevnNZrPORB/rSQaimLHT7HNRhSg4AQXbW/kI9UDHhBiDhCuVimIqT3rRD
         3wug==
X-Forwarded-Encrypted: i=1; AL+hErE7KqnlIEVkuPA8vFLxgSRMbtzDuohlBkKS0kwL3TKcpaXupscvEEeaamkaa9520wnkUo9ByISvE+jc@vger.kernel.org
X-Gm-Message-State: APuU4Z/l+m6mVHqLDJZiU0X/8VFKaOnQrncaNBGi+URxlYWob0bitVtV
	cuDyrBxB//iRwzuCfHRmQGWc0JCUdA8PwOF6Qfc1RqSACytB170LQ3pCzGB3XySMkQ==
X-Gm-Gg: AZFdTZeMDQqOBBtLGLd82WE2uCTZ0+BV4uoJQ50DQPsPecmxU7ILgUztD+no0ikCiUY
	QpScWwEcYv5ymy0v6X+Dwauundr0AoC1hWvTCYx20orgU6m3R20EKjWaYdJlInGjD7tuzDAlzfT
	wJ96b+SuAO47qpp1P0VgnKy52XGeY5e1haIHYepHVHjZIDev7Q1JMyn/IzXqlN0M3Z2NtUOalyT
	bhL/UtdikCQ5XL5B8H4E82IvFfsq++I4lRRgYZ/b7NkC5clH/lfBNc9YwoIVwpI5izhJa+GPeSC
	b8giQQdapHzEB91iDWaGWMTZ3NfT05OFOSW8Q2SyXM2sE0xO/ieG4GVHLridzrLMRs/2CMeucRr
	1M8EBMO8y7395eF85IUDWsPArpBKJA6u8Xmr3gWdgCQmhKXE6ackmWkk7d55BfAxWF1et8RTWPK
	yBD3YV4E9iBf3TD8iwfklS8h2LbadYHu+aS+CXbpsJmiuMDKwQxR8m7whVx2aK8kjEAZI70bh/v
	CD00+ISkUSm+PkhBjLBIpt0ftH2fRRkCrWFUZq1lLCjbSbnFfwoBtNWG+prN26odkji0LS0SGYX
	hBLH63sxJ1loQutynNBTTbxYp0csx5N5Giuju1lWflADUodQkZblzakUC9BTeqWKxaXsCMwSBKo
	DSL8cX6jLtmM9xaHipx0ZHDwy4qvz27kK4Hqakwc=
X-Received: by 2002:a05:690c:29a:b0:8b4:d8c6:4d93 with SMTP id 00721157ae682-8b5204aab84mr136990267b3.35.1796042435430;
        Mon, 30 Nov 2026 04:40:35 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bc515sm131668367b3.19.2026.11.30.04.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:40:34 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Simon Horman <horms@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org
Subject: Re: [PATCH net-next v2 2/2] net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE
Date: Mon, 30 Nov 2026 19:40:31 +0700
Message-ID: <20261130124031.2391551-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130122905.GD804035@horms.kernel.org>
References: <cover.1795143925.git.jjc@jclark.com> <4af45df52cdd96da920bc36d29bc341615bbe95b.1795143925.git.jjc@jclark.com> <sashiko-outbox-226601@kernel.org> <20261130122905.GD804035@horms.kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 12:29:05PM +0000, Simon Horman wrote:
> On Sat, Nov 21, 2026 at 03:47:27AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] am65-cpts: missing per-pop TS_PEND delay in
> >   am65_cpts_fifo_pop_event()
>
> Hi James,
>
> This does seem to be a legitimate concern.
> Could you take a look into it?

Hi Simon,

Sorry for not replying earlier. I had been waiting for the netdev
Sashiko review of v2, intending to answer this point there, but it
never arrived on the list.

Agreed that this is a problem. The TRM requires a wait after each
EVENT_POP before TS_PEND is read again, and am65_cpts_fifo_pop_event()
does not do it. That is existing code, but this patch relies on it.

In v3 I will add a patch before this one that makes
am65_cpts_fifo_pop_event() wait after every pop, and this patch's arm
path will drop its own wait.

James
