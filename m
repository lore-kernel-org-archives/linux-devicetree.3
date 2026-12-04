Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385430;
	b=Ng0hFeHiAXXt0/VjBat5Z85h1oAy+fRZkdK8cPvgQXbruiT6BIU8kfWDdvW5KnZ7riUQ
	 CuBJL+AvCtgp5YCt7m4/wPaLulsMSEfmnHFnVCBhcDxgqgoGercM8DVmLI85cmQTsEQzX
	 VB6kv8TETsHzcBNWfNPsCJtvWJ7EDZB14gorYQz29XHejTrlzVpCrsH7zBhqThKzSOf25
	 Ep5DZG8hfDdmjYMarSMpiZU5Ifxs2o4nsgWlklz+sDdPPcBi2EOCR8bvMdfOzDXV5SkkJ
	 VedAMKvcG1ReHeTXuLVCY2QNZkhDcrz+ibFR2EoPay7zducls39gkoQE3k4GZ8wz3UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385430;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
	b=CEdw3QbBkOdyGr8ZWc2kAXVor1kgXsRCvsaM5wHwCLFz/Abkhgsu+AuDksQUV+4qtMYN
	 CZNcgS29MbxqXEcjkXr0kWMyEAV5u76FMbxBkB+QaTFLooMXLTCy6c+GJlnow01tErCZl
	 Z/QrR7DfDnKZwqTVkKiE2YyfF5+rtK14yMCejgYU30524CUJaBPvYtIqqq5mQ+UlIkZVE
	 jsJ+luS95+5G9UTDEjVqhzCGMYw0ivGnd7NmIQ+Oup8AI0QBRWcUQynfJpplez/HCBL+Z
	 chLwyB/AYbYNOoWThYr4z1z4yByAuiOuFlA5cjrIXCp4GL/N30yjmXRxCZZe/KkNIuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PYR8sY7E;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UNYnZsFy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4564606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4564606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PYR8sY7E;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UNYnZsFy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796385428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
	b=PYR8sY7EYrVRdPYMJAHxqeFtY3o2RB/WwLPG28moz013z6L4TEdlvnOH7y4jBeNFd8RYfk
	YC9guil5dkAoUskT1y3tMyAsHYJwpnEtrmgGM9sYpZJKlTRdH0+cjFtUWiMcP/4PFzxBdA
	QHNIMN3uDjTMQ8OA5Jl/PeImu7lvu2w=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-439-rEYSLwbLN7WmuNaPoywUhg-1; Fri, 4 Dec 2026 11:57:07 +0000
X-MC-Unique: rEYSLwbLN7WmuNaPoywUhg-1
X-Mimecast-MFC-AGG-ID: rEYSLwbLN7WmuNaPoywUhg_1796385426
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e011829easo639991f8f.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796385426; x=1796990226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
        b=UNYnZsFydfIeuzBkCFPyHewvK11NYPAlaHMGTCYnSPTAIL1fIIVEVjw0dsvZtFroWX
         Ss17fuTi41txaQx9lumoKdyF//QlQS881IqbeXkvKYmRss/xwHITgMSoB+OP99CjCIuh
         KQo/2AmkbdSkqiMGJzfN1pd4N4i+ld0ovs6omx8mlR3y5zyYbbm4sQbqjWGxEehRjoF/
         ROPigLwC9s1mnEwruGLNFViDgbNctHFaG/w/1Eshe9suOSDM80BRVQ/66+JeNt/MCNZs
         +SzuLXnHPmTWNzV6gPX6dOKYTAc9hbozqhlh3NTbjmD57zw0QVe+9CoNGhY6ElVI6jfs
         ryvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385426; x=1796990226;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
        b=Lw18Af4L7t0mMGx/tvjYAkbyiMtbH+vlBPQBSQ2gnAC74nKXKK8FVv7zEQpm5axNLc
         ptOVzqEhQ6mrMZRGqVgMFKy/zEJ2qjChCle2EX9lTE9IMWGOrCaNkwcwzlhB4XNTw1V9
         SR6Eil+hb3iDGp97KOsGWtbWzzfDrlHiZ0ce7a8ZowGtr28aHsF7u3Mz+f6deTKdqwlV
         5kccGCFTUdaz5n/kDMpDwf8K8EMvm815NpcP7T97thcR9U3TERykvlvAiXRVKpzEgU24
         w7cnjoRb2piZC37v4EGrdnsYLojMzvb3RJsMktj9PpEvoJCI7Hj+krrCXzR2FWbsDi1X
         zV/Q==
X-Forwarded-Encrypted: i=1; AL+hErHTujqfdsMq9YKFQFzZ42hk59oQUjdGo4prxKJ4Zu7fg/hddIQZ7GgJmlMtzoFs5lNru4HwAktVJqU0@vger.kernel.org
X-Gm-Message-State: APuU4Z8jOCzHl5stI2CbvTD0TFd8YbdVKrE2oEblVvdxpMm95wbd7g9j
	qMvVH3uHkKVoA0JGhqnFT1Ysa9r36HsQAk6Hfo6K0t+BSRdkQf3e4ff1bDd5cKR5QBpkny2Hf13
	tnn+U9Nmk/JY6rwVFUcAat9nHdr/RWY9pyp1mqe7grUswp2PzFOAt76niAJH8t5M=
X-Gm-Gg: AZFdTZfKTUJKDaXMrrqgXUkosBFK6SmVoG0+V5QtGa+ZvVnSra1xW8h7lkew42tKRNw
	ru79u8gIr+lR/tfdokWAKdF2CPC211NeMuek9kwyJo9R9P5oCPaJzo0iRvNGADK0XdeBpzT1y2M
	eOKPSYdCgM0x91b/v/WLxr2kJtccLNR8zgVKcDPEM3cpB1YFIiX9bYto8yjHq43bcPatmFe2nvM
	7O8OU0vvO6mviUTtNPlqSuEkblE4FhFr8LSV+ahRs4qHfArirM5TRwu7KTaSs0XEKslWvqZ7RDy
	qvQM83YAi3476LAi5/EiPL7e6aMgViKwArr/Cw8U+ZF+wSm6WfLYEkpYg30Mi454Iw9WR4asq9a
	Kbw+Hsu6F+R5dMYn+8omSq5KSMG6n6bEElCc2Ft7xQ3gdIgN5p6IYtkkBs0e6WgbxVsw2ws77Fj
	VBjXAyMUHmMCQoqFUvhqJ6/UDgOkhgPH3/vhXsdmZ2D1WOkRhN9iSJF2+dUeUcJjhkOczoNdu1s
	aSPGmG+jewQhxTMji6Txx4nPfu38iEgOwQshRZk/iPPOa/dIfGIdY0=
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr33515265e9.34.1796385425818;
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr33514865e9.34.1796385425471;
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
Received: from [192.168.1.99] ([67.218.237.198])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm161108385e9.6.2026.12.04.03.57.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
Message-ID: <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
Date: Fri, 4 Dec 2026 12:57:02 +0100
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
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 11/29/26 15:42, Jiayu Du wrote:
> Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
> across repeated reads and five unbind/rebind cycles. Reads from the other
> banks returned zeros. With the separate K3 thermal series applied, all
> seven temperature channels resumed reporting after each rebind.

I'm working on SpacemiT K3 enablement on the K3 Pico-ITX and looking into
the SoC thermal sensor support. Your cover letter mentions testing
against "the separate K3 thermal series". I checked the archive, but didn't
find it, so I wanted to ask if it is going to be posted upstream soon?

If there is a public branch or an earlier posting I missed, I'd be happy
to test it on the K3 Pico-ITX alongside this series and provide a
Tested-by. Otherwise, if nobody is actively upstreaming the K3 tsensor
driver yet, I'd like to pick it up and coordinate so we don't duplicate
work.

Thanks,
Iker Pedrosa
