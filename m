Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390856;
	b=dNV5s4jLpqBZN8y/WnmbQRpkv60mRcFvOrQE/S2sekzqHomZbUduHc564uNNBSsdwiOp
	 ho/hUz91xCEq1WwQ/s0KLCkdRqeNrAwYmwzfHeK61Fozmt92AuxW+xpCCvfPxqKFCspbn
	 uZHMLJs+URMQn8A29gab5+Ice2rMho70Cm6263cPajdqrp0r6uL7C5amnWpA7VYfb44pX
	 IQZYgT/YbBmvRXgLr9TjNWO3u0Vu/OISh2QFU9ThKio1f6dNIGMgAR1p4B7Wh9QcIla3o
	 4xThgUuItRWBYLKwfR94/2JOy/9NBqEOh/aJo6gUGMGeGrFoQFsJyDKrOAJU/UnpW6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390856;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:From:To:
	 Subject:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
	b=T9WtCVTQRnxHLiSB0WT7e6q3tU/CO9T08geAMZxbmpLY0U2+uM24wfGL2620y0vnCrIa
	 7yU59GZMrrw2aMW2OSp3MwXtwl+mwe6VDW6joQAaL+5fI+rW7i5z8MLDaquPeGJqyvl2r
	 uug8H8lTvWGPgJJM8pLdAG04xS1DQePNR8XzxLSahnKnLwjqvoDgJk6ZI7k65bEmqEKIE
	 ZsV2fYoWadAQ0fyE9mrfupU7Rer+hQgpSl/dCgwfXVIfm/3L48fzKJpf8mplyGoH53Yn7
	 4KJstwXRL77LUn3R78IuqdF/dFiQhbyo27nZuOzI7AqdAfMhT3dHAZ2rJ7E6/+jbL5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QNykBtyJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=K1sm66Hq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E2D606A692
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 13:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E2D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QNykBtyJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=K1sm66Hq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796390855;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
	b=QNykBtyJKFksJnnu76EM5txzP0qOSkm21T0X9Q9POBybZhEbbBFOuEv8ZffzIA/y/88DaL
	0+9TtLc1Hd61kmeJSoaz+LvDZxJoTa+U3NrFNjEsr8GWgl4QhLf6eldDY3e7fYDrFalKTU
	b0a0yH2JTx/mb6A7pGxA3YwlyG36r68=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-547-dvD4mZlmPQSAwQj4ldaxkA-1; Fri, 4 Dec 2026 13:27:31 +0000
X-MC-Unique: dvD4mZlmPQSAwQj4ldaxkA-1
X-Mimecast-MFC-AGG-ID: dvD4mZlmPQSAwQj4ldaxkA_1796390850
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so6287055e9.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796390850; x=1796995650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references
         :subject:to:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
        b=K1sm66HqRcOM4Rmk8s4f8pEFuIu8wQrMBhyBgxW/BQfiYI4FBsfX+2Xk7wZGCg9XXX
         Lojswm3DFntWq5OylKfllg2hSLZELgg2VoBs+dW8hxtbvubNMcgZWiDla/eAQBITI3LE
         gRIpNL+rZtoKAtgGsGt0fj5lMgMsIt2vF9jgd0DlzhKnqCScj6Gf+P0/hVaC5+rNNjiy
         aAK2TfWbcxzQYDwo2/aAc91ADhpBF3fTk6sGn4LmzhbSsZc8FV6E/A97QYV741quBjIg
         /T3M06yXwbfJ7rzt1qBCMvsf6hAFRlpqxnm5+hadNoFfNccP8dUf3yLrkO4zuxzQ3URW
         GjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390850; x=1796995650;
        h=content-transfer-encoding:content-type:in-reply-to:references
         :subject:to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
        b=xcj8Zrt2o2+ojp4Q56g9UG4npaqDowA9LcSD2vuflGsG2AKqb6p1dpl/W8X0qs1/FF
         pn0DqBEpSfVj97gIn7TLNPIczdi2lC/WNWkiIRHDAAEeDNgAc5WSmA5Zjz8qMiaVmbvU
         7g71PI7L8JK38T+0NV6vBXYUZOJN29dPC76gN7rNw6ugU6m7uUFEn7kADG/yjPdZh0lt
         b4XWBRdyLuPKa8Q3WXw/n18jCdF/B5XfYgFBf7dd3dcu+4ll5x37TcbpS5ToO332XmqL
         hfPu2ozBk9Wsr5OVo0bVK3hgxiaEn5HmjTUwAOYA/umaLC7V/xB+Pi2zlm0ko6Kfb4Lk
         Wbdw==
X-Forwarded-Encrypted: i=1; AL+hErHYQjW80+YQDfs93Gis5Jn/LoA2TmF55EBm9ES+45Osm6G6gluUCPlgoJxtAlW/cEsT9fUZjRFQSuzb@vger.kernel.org
X-Gm-Message-State: APuU4Z9JpOTT0DQdo5lmCCqrlVPUA7zaA6CAFNjBTN1B+G937SMT+vBp
	oK+4crCIHm0la+0A/5cLBYpRKKJLLK4Ozj7stILKWr5xR/bNpRrqNFRsw6C46pbyhCkcqsJhh5u
	tajQvOke8XjkmonQmv1HJccbmTR3zHbYRsZNYtkobvFgdukdecbSnIScQ6JakfRM=
X-Gm-Gg: AZFdTZcnWNANokMtQCWVi7OXL0V+l68349RkEqpymi/k8KBDR8C5U3mZM+5fgPPCPqE
	aSzL2abfTJ0EF2Oc3P32JjOaMQOSN3a/BYeiAoxWd34RKBuphNw3qwKccCFt3sjfSsq/fhrmtQ7
	+UHUJ7iVjrvaT/RBy3rlJhPHHA9o1DIGOqPzipanJMevc8WbA3Byl71M8BVmm+SG31kWC/dQBZ0
	kMswRkbGcuK2iiOMP6X8Dji50cb73bxv22bU3lTK2gwjG24l0YdVrgQuY8iRqMRziz7hI4iPMZx
	mfPJzLMFEeMIIWaz5LmQAkesqAHOlDsFLqlMf44tG+kSNEV35ZRbWZITJkrkTBpbyuMBrlJM84U
	mipnxh5x43yUXqQqQbkORk+l9B8tz/sELV+ThQ0USzky7SyvDNPh623kOO/SM91HdsHglfTnhXL
	NWpKt9GjxxDUPSmVsXRs4jUEi64yYnNbOE/GOhFHKRD6OwNq7+TPR5/O294063m9xb8U8Iv2ZY0
	lC/Or3ypMGh4riVgRu3oAxWks5aTohTDAbHJkxfX803ifqk3tnYWA==
X-Received: by 2002:a05:600d:1c:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbeb8dda5emr30318375e9.23.1796390850538;
        Fri, 04 Dec 2026 05:27:30 -0800 (PST)
X-Received: by 2002:a05:600d:1c:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbeb8dda5emr30317965e9.23.1796390850155;
        Fri, 04 Dec 2026 05:27:30 -0800 (PST)
Received: from [192.168.1.99] ([67.218.237.198])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm5617290f8f.29.2026.12.04.05.27.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:27:29 -0800 (PST)
Message-ID: <2d47882e-8139-4b4e-a0a1-cec3ea949b3b@redhat.com>
Date: Fri, 4 Dec 2026 14:27:28 +0100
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
From: ipedrosa@redhat.com
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, me@ziyao.cc, aurelien@aurel32.net,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 p.zabel@pengutronix.de, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
 <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
In-Reply-To: <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 12/4/26 1:38 PM, Jiayu Du <duge1256@gmail.com> wrote:
> In the meantime, I'd be happy to send the current patches as an RFC,
> with that open question noted, so you can test them alongside the
> eFuse series. It would be great to work on this together.

Sounds great! An RFC works well for me, and please CC me when you post
it. I'll test it on the K3 Pico-ITX alongside the eFuse series and
share the results on the thread.

Thanks for the pointer to the downstream driver and the CFG bits
question as well. I'll take a look at that in the meantime.
