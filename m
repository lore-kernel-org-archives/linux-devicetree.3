Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099222;
	b=qyeGp1MdnpYyoXBtBcjcKPvBHAAzR28vACqYCSiayUYVqzO0Fy+4N6l6GVrTwamPJI2c
	 Bd+MR9Lwz7igilwSig0ar26lhpp0IDiYLz1qdSS18su7myUObZAyOZ2GAwzqMGFnbj4ZC
	 +/nAvpSh6jo0mRxu13rTzZQ6Yv0us9MpVRQnnFji+IkpRvQ6GEdLUqDawp1467sYYGoPq
	 3p6G5T5XS3ILa6qTdH4AxQ7/j6IAbaIM08aypNUeOhoMofZgAUlRzsRDy5t7M433YCZVj
	 ZdoW4cIKIl+jYr5p0PShLX0GQd+RBwCi5LdYOeA+UJng0cVktMcUtllDVzjKMYVqD0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
	b=x5XPrW3ZtQArOzCvTCmYk1T+kqgKKCN1LE/Bk7kMwnqkj3TZd8cMVT3pXIlQXkLQSmS5
	 3nQW/7rX9LufY2gpJMHHe/v5wtL/QxIMuai2U5gm/NqQqStO+9YZirZf46FuELcx5SQpp
	 9vrmPEz9N2okzYEvE++af+EaNdImMi3HUlDqb+yMxytXbV6LNhkbREBHLg7ldVck2TLMZ
	 R7TttKSudQUlcd+oU85waSzNNoMEZdrxw2ep7YGeYymb2eTe112E1s9b9LOfWRZ3j5i6j
	 EgbgU8hkzgxO+liDXt5Rzp4DCvfQ12tCF7bDOLaaZiuZl8bOyBBc8EPhPspsYMQApxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=null-ptr.net;
	spf=pass smtp.mailfrom=null-ptr.net;
	dkim=pass header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=F5UN3Yjt;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E2F606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 04:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E2F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=F5UN3Yjt
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso7878525b3a.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1796099221; x=1796704021; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=F5UN3YjtKbLrqzC6VdnEAyUA+h/Etjr2IWh+s8pHlIZSrlp3V/lsX1jR9fhyZjM9T2
         s0T63bINujwISzoFU5rUgT0NJEDNYfA703WSr5+cYEG2Ew4qekd3ijKaumKEtzoMnTK8
         mDBkYMXm4E3roHv2oNa5fOvqsUOwtKpfMjM9aA2H29ib/iTzgFqmSS2D7ouE0jbnAR0P
         o5qZf3tYOrHgxZnApL2axuYBwK6+A6CVkzt/hHs4nlWwvKXnxfwL4CDeLIoweyswf/7T
         nswSMUW4OnldMGCwl6jECiRy9s2iOt3sBwhum39eZ95qHev+anc519ImPiTGvIa2OGE4
         BEZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099221; x=1796704021;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=DkEmStiX72z8YWAl5iv2wRxD+8hhAjGgeswpo69f+UCm5umGNM9+QBqJJganhEmYhF
         03u9H7otO1fAAbQI3LKelNHZl8frajV2N7ww3TXLJwxwZ5gGU3rgwiBy2OS0p8QrD/CT
         x/OhUz7UGE7vEWREmYT6EUMjqLWCzBNYfVl/sOsnlOZAFyg9O9ZLVyYmGCXenfVslzcE
         nhpSFtroZzSeD/QKxqM3re0cIe0jBMnoX1RiA2DZT3jz4KWky+1KB5JV9FDev7D/pfWI
         HNbghT84Z6f0Cz1n2X5Tu2matDz7DXMH7DmU4LquN82G6Y3iKLk5+Fb0AIk5QKLjexJt
         FYhg==
X-Forwarded-Encrypted: i=1; AL+hErFCr252mp6zGEVl/KGHTuVlEkLWtoumjkuphULI3u0FVQIbj3j7JPPSfs3Yly7b7DDdGuM7fugjtj5v@vger.kernel.org
X-Gm-Message-State: APuU4Z8EXX0e7MUYGOFEEMG6QfQX2k4Z16UFlPMlwhOTvXKJmC+yzygm
	aQykX8RdupEgwAw7VI+ecMD1G7E+4oiAj0m28nQqiv92turjrxbCenyXhO3eTmVt0DE=
X-Gm-Gg: AZFdTZcoFc32lwZxzecivKba/MiGI6LzFIVBmsKo1TDP4pLziVEAy729GYGosCRvjLI
	xKsmu4evq8CJCv+zwnx9FKuS+QzXSBklJl6d0WtP+nQCZ/AVwEGi/dB2PFnWPUF/BlwytGGI8bu
	xQPdEMC9DxbOlYlV+3qZLWi5A8Yd1pQBlhopm0Rp2YpEoG2MDvRAirZFgIVhTZRsVO6uVNO1vHg
	hj/U+JTd4RH5mzz08H7bjeV1jqRgXrptHlFp0rb2vPtqTMfKkGX5h9evmeV/F6K2idZp5v51p8E
	LxTgUYUcjMhhdtPhkTuA0abiQPfej6S6t23Qyz8hkWCcfYpWImL1q2IU2eCWidDQ/iBdAxcI4/5
	mGs3rcs66iVGrDQpuOVw03+kIBt3zL49X+xCoxQ8BJCs7CR0dOWqmmiKH5lBTvd5RiTqJE5bmgz
	XoRlhL3Sv2VAN4/R20L0M5Q2e+SOCWvXKLJKG2MGvX8oAspMXS1wPvIsdJGLFibQ3XVTaJwUWBh
	mKRNd9Uycp71xHzIf1qGUXGibk63mtdte3yqS/kAe/Bl2OoZcBp+2epQBFHkNxyd9YMDZbUNq2X
	9UPgOTEpVNACeRXDpN5ppq1VBEhpwz1dDQVlx9DNdSjC+cQ+WjuPJy+/zTBujYEK+aA+U5g=
X-Received: by 2002:a05:6a20:430a:b0:3f9:bcb9:30f1 with SMTP id adf61e73a8af0-4014c3508ccmr41699107637.44.1796099221307;
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Received: from ?IPv6:2601:601:600:2b0:23b9:73f7:5a72:1c44? ([2601:601:600:2b0:23b9:73f7:5a72:1c44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm19222523a12.8.2026.11.30.20.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Message-ID: <bad938cae603f60b550f7efc1c5f37082cb5bab0.camel@null-ptr.net>
Subject: Re: [RFC PATCH 0/6] media: rockchip: RKVENC v1 H.264/HEVC encoder
 for the RV1126
From: Dustin Lundquist <dustin@null-ptr.net>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>,  Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner	 <heiko@sntech.de>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney	 <bmasney+clk@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Sakari
 Ailus <sakari.ailus@linux.intel.com>, Michael Riesch	
 <michael.riesch@collabora.com>, Mehdi Djait <mehdi.djait@linux.intel.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, Gerald Loacker
 <gerald.loacker@wolfvision.net>, Nicolas Dufresne	
 <nicolas.dufresne@collabora.com>, detlev.casanova@collabora.com, 
	paulk@sys-base.io, ezequiel@vanguardiasur.com.ar,
 linux-media@vger.kernel.org, 	linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, 	linux-clk@vger.kernel.org
Date: Mon, 30 Nov 2026 20:27:00 -0800
In-Reply-To: <cover.1794666330.git.daniel@makrotopia.org>
References: <cover.1794666330.git.daniel@makrotopia.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Daniel,

I tested this series on an RV1126 (GL.iNet Comet "RM1", RTL8211F) on top
of mainline master (v7.4-rc5), with a small out-of-tree carry to bring the
board up.

The H.264 encode path works. Via V4L2 M2M I encoded both v4l2-ctl's
internal pattern and real content (an MP4 decoded to NV12 1280x720,
120 frames), and the resulting bitstreams decode cleanly elsewhere:
H.264 High@4.0, correct GOP (IDR + P-frames), every frame valid. The
PD_VEPU clock tree (2/6), the encoder driver (3/6) and the RV1126 DT
nodes (5/6, 6/6) all behaved; no oopses or warnings during encode.

I did not exercise HEVC.

Tested-by: Dustin Lundquist <dustin@null-ptr.net>

Thanks for doing this work.

Dustin
