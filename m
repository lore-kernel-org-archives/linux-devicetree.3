Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195437;
	b=cNo/KEqnDxj4EVQXYUfi6xp8nQgSZve6m78iQwE5TcorgkcA9oc31W+98JfZRglkmjeW
	 Y/an3GQZc48zyan2Lb2dmSCweEhiIbjM4aTGojmg2MrVzsK1AuwTgQu5r5TofUQ0ZBytw
	 LQSTm599yx0Z/XMdqsflxysCwOrsYfAqZdoEa0w3Kv9a8tZFWd7G+G6kvnxwb7IJu44Hw
	 +hov4P0HXeX7FLe8aTSpbO0TLGIGIotsgUU6RT4R1Btx5rsMxEkAsIFCeYhPemjl8mjOG
	 kfK1hzYJ712q2dT5yC/qa25CjMdoVb8KTh/yEk8r1qokqrjkLI2nKVftywNVTwbZ8oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6IBW+wcNUqBJ5CdaVX0b0gDvQxu7Z41efMVmjSQiJIA=;
	b=cuAS8AlDMIZ78UJnqniDBi1QLTa6VAfhRXDbs5ZdaAay+tlv2bmSpavzkz/dQkjxpzcK
	 LC3WUTcn4eKRs21o6RcZxSnJi3njhwxqXe61eAF23ibfxK9o4lyTnEKysVkS36vZlHPPG
	 SiM1dhnXbJfQHDvHuiYJ/P7xYqMG8SqBT2UnaTXMAtbXKrVRHXLpKsAyVk9K9nbrYPWnz
	 hfkyia+QRLwMgFfYMNCxX3MkLbRw6SxxnaPty0/r9e2uPJKqPac5f36H4lryjvPCzAPij
	 zF9yFPxuYHMKRL2Cw/HTcByZVQoUyyFUiazrRi4CRyZwR3gOAT3uC9a8IoW5ID7RNcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tEx7b092;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E0C606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 20:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tEx7b092
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so27846315e9.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 12:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797195435; x=1797800235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IBW+wcNUqBJ5CdaVX0b0gDvQxu7Z41efMVmjSQiJIA=;
        b=tEx7b092oycPeoCZtNjeMd1PrMZfTHFGczIzGwm0G2dp6ho8rMihspGqvAR+QwgCzi
         IKYj8VRhRu5pdHaxypHInviNd8PFXD9SFTZEVNAp8/u1gwzu6iCuuEC8jfFZzbStx/XF
         nrZWxV70nnJ7BwWoysl7FYRt7xJJecFKutOFG6reAFXEoCAjTDUmOtHu3QnJfDuqnz1H
         0ulcKZeY/dr9LroZmz0MLhCNS0lHLkH8s3Sfx0obtDTNiap8oHojU/MuAZVAZ+AwJ122
         /nZB0BJe5JC1mcOLdQsCesCH5vO/PdcpdZ/fztawjVQwkWI1ZXSVVphLi+Dl0hIaugJs
         ZiQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797195435; x=1797800235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6IBW+wcNUqBJ5CdaVX0b0gDvQxu7Z41efMVmjSQiJIA=;
        b=2k+RhKnrid8xJYXX61FBpBw32zRPu1l0OOujiPWQImB0ESB3TcTV6zvFU4AaqNUL5/
         ZkiWOcQzgj68E6YOtyt1uYrPizO4lQHsKDd15y6q9Q17fEZKg1jl9dsHEULuzo7844xR
         S+D1XnUQrCv1gOo9x7hsFDlRs2IcLJzXijf2OBsgsXI/no33XQZphNdKSwjGJPUd0ddA
         9w79JcIxptU5ar26dc2ey3Khm3NknHuj/+Wx8tPNe79HXT6XfvrOgqFizpmD/ipewTB+
         qIdjglEbd2FVInlBjFYjsq9+MD3AwCxxEWPU98kcA+zbVKyd798jid7BzWF4lMV4JR5X
         9KdA==
X-Forwarded-Encrypted: i=1; AL+hErHQIRbipY2V0oztVZmUOtzMF9WVJ2NEd8XeSI89EdtFR0Szc6GvW+ErA6wbYPTIkStxnYGWDgQ3f4L/@vger.kernel.org
X-Gm-Message-State: APuU4Z/2bt6jQ/MiZ1SqOyhNb/+lSF/GElFpc1AGWklYnJQiakpU0fhB
	P2bMxx8WXSDG5fXQTAdcHTKifnA5m+Tmn4QhdkkfFfV+5RkSKFo9JdPLMcEgl4Gl1p0=
X-Gm-Gg: AZFdTZeXp+30WUL3rpAVH9fKUqV/4ygmAHrtbZ7St1F2Zn8/no9W6qluk8CY0xaNz1K
	4t/EYP/jy8HisHf2cxpEjNV8FaVnT41JQMc/mXya974xdXEGs+4mVVKb60VwKyOmIOQTolwTAQn
	Iai0Xx3jnw4WGFG1sxbfRCYaRO/AYhA1hGtcajtHQ+GpKiul2+/G9j9p4eojxO1sfC3ON42BBoY
	bPqHY4Vs6IkxHBGrdc3ZQcIAD80Ec7W3kSZdVuH9yDk/YS5l/KkxhZk7k5cqbiv3vCOdk2xdpe2
	yZlHpf+haLu8blRGETaKudjbEsh4Tkn17Z7joap9LeCXeAOq2rWhaVVwUdsS3cCcm0z1vpDlTrE
	rN+Je+cT0i0PPSd/KonPCmbymHjcsSSKEyAu6LtXpZlQHF5COSjy7jzYUobtc95anDRBYb1qJDH
	klSzYJZ7ARGoIfEeHe9DQXMfmJhWumvo24qxdoIifsP0In6LuhD93/x1no40UvLSatgoS7HLX6f
	/3uhTedkjIy8kvy43QWD3YyqUEDsmv/pm6dmjVPncf7OhynGZxgr4Sr6gcutd4/StHyx/qwzg6G
	hKzfrFqFHi6iTXFuB5yxJ0mRi1WRxfo+GiQGVhfM7zDSjzJ9eRL7th6IUF/Z2kbk1SySNm9IAnW
	xbxYulIQbq9Y=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr84697125e9.1.1797195435186;
        Sun, 13 Dec 2026 12:57:15 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7f355eeesm55901735e9.2.2026.12.13.12.57.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 12:57:14 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	jassisinghbrar@gmail.com,
	fabien.dessenne@foss.st.com,
	baolin.wang@linux.alibaba.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	devicetree@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: hwlock: st,stm32-hwspinlock: add mailbox cells and interrupt
Date: Sun, 13 Dec 2026 21:57:13 +0100
Message-ID: <20261213205713.3260-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <366d3049-248d-4f3c-bcfd-ca66cf8a69d2@foss.st.com>
References: <20261125135231.98914-1-gerard@teslabs.com> <179666299634.1007109.8835763286712470402.robh@kernel.org> <366d3049-248d-4f3c-bcfd-ca66cf8a69d2@foss.st.com>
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

Hi Arnaud,

On Tue, Dec 08, 2026 at 05:59:48PM +0100, Arnaud POULIQUEN wrote:
> This binding seems to be for Zephyr, which uses the HSEM peripheral as
> a mailbox on the STM32H7 series.

It is for PebbleOS, as said in the commit message. Its STM32H747 port
runs on both cores and uses the semaphores as doorbells between them.

> The HSEM Linux driver defined in drivers/hwspinlock/stm32_hwspinlock.c
> does not implement the mailbox support.
>
> In consequence, do these mailbox bindings make sense here?

Right, no Linux driver uses them today. The binding describes the
hardware, though, and the doorbell is a function of the HSEM block
itself: releasing a semaphore raises the interrupt of each core that
enabled it, whatever OS runs there. The interrupt line is not described
at all today, even though each core has one.

These are the only additions needed to describe it, and they don't
change anything for the existing hwspinlock users.

Regards,
Gerard
