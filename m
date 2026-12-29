Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536520;
	b=N1La5qgz9vcFR7YMvCQD2rAGUaMejE/QMicHgyO4c6H9UqotDL0lKUh49dvQiUh/PICF
	 et1jlL11BDE9ddFVzz34eKjb5H2yxQXFdZh9DaeUARD3LqYwENjk5LyYpKw89BEyBo8/+
	 63SdSP8hqiNMX6de9Wv0RIeq5jPrEIpJPh0PB5oBsrLbiGKw/HfVeTMq6zHJg9YZZpRQC
	 yKdqdOizSnpRMtCKLrZdSQhUNbGP75iYlc72oq2FoLCjJwrq3y02Ann6y8sgXguMJ2Sza
	 DF1QNkb/f0HDmN1XRqpbkgDYutYSOC7eZSVX7ZhK3iktcJacgfOw2ikWhhApTfgdvGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536520;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
	b=EZKvzYdOhyUCARfzHt6aliUyalLWJE93lzJwmyV9HUsuquisVZWbMUk7pPT7sDBbXn0/
	 DqO3KFVUc0pyLe2iGq7Lk0KfvlyXMvfZtOsrL1q3bfCnKKdlR+ULJ3kGfLV5mC3bJCTby
	 6ZpuoGrHzBZ0ehFunQFggl3u8acX3yY2/x3226Lh2xQCk/5Q9lGxsCUqanpvCig4DVgBR
	 QReNSXq8ByICMZv98NEBCu1cDvz8C1h2TSVTy0Iin94mteNoBT4bFfglpMKnVYSof5BFh
	 L4lbD/6LKWBtnKRGDb7FjCnutwaWQvMgFeMS1MLu3QCaB+fyTNCiS2xRtsWfJXhu3BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="FPnZ/GfP";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QjU8XUuD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819BA606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FPnZ/GfP;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QjU8XUuD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798536518;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
	b=FPnZ/GfPxhBef6SxhQShGJUSqg3I0KNmjihQvh4shKosaHAJMBwL5KoSInN/pz8CPBc21b
	+3C4a52bU98zi8YHr881i9C1haP6g9uP4WBqu2TFRlvjow4J3LKqpc31bBgI4FqX2UgczW
	w5T9K4wuIPghLLAx2wPtyl6FGXm9Rq8=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-551-FBJDEbhnO7uhnyC5Mi09sQ-1; Tue, 29 Dec 2026 09:28:36 +0000
X-MC-Unique: FBJDEbhnO7uhnyC5Mi09sQ-1
X-Mimecast-MFC-AGG-ID: FBJDEbhnO7uhnyC5Mi09sQ_1798536515
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eff4679169so2948162f8f.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 01:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798536515; x=1799141315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
        b=QjU8XUuDfFV5oqY7Yr8CdJ+r00iGq2QbyIR8myE8kWuK8vJ+i69ZPTRJyLF/iILEh4
         fTaeLl+rCdk7a+iKh8EgxSWwyZ4mDbLorUO6y4v7MUBpf5am5bynjGhhk1AxF2961/6C
         KuUe3Ps9MAWaTG/VIikzZsacp3eeX4DjK06gqHf9NlOONvc8g5KMQjv1lxrgfhPdWQCE
         ebwZELCPfcfY890IyptJPQ3I6KqSAEPx371fEk6T41S8H46I8j/O50lB7BOenrZwGLzk
         LEYgb/TQPOB/TCNN8kq8Ig2RO1ZAeKtHgkp6yKku8BezNh5fy8nW5V74QeUudv8QuVTb
         nUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536515; x=1799141315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
        b=2TnOZcPJJyUEZ8f79TohEglJmxCAZewNZdKl91777LkY3+KVF4q31xK4fDL5BYlv3R
         6mbGOOuDDtLTBEhZeBZMsys+2rvBGJF6W6lev4nxmN+ZpJEMAiy9HggmI8FvzQ6D9Pqk
         YyeoMhChWZ8bzMLRiitowvU3kpciWdAD+9hcrnyhsYAPmUXAaXqnvROTPlUh3gspF2jO
         amDyzg4sJQhHEJxRLlxzC0Ybech3/mbJE6fOWHbCkwprcC0Kr/soD1dL9RlYeWgBsYR9
         tohchm7MqQe8SxUfO8fvnoO+DD12Yon0OX3l0cZDga58ZR8OglKcUW1fL/d5VzjG8BMw
         urKQ==
X-Forwarded-Encrypted: i=1; AL+hErFUVNFdfzKIX52kJwQZlQlwng4OgYqVsbwPLNpT4eWrT3vohqn4LiEF4O4C1sRntZNVN/t7REFe2qbx@vger.kernel.org
X-Gm-Message-State: AB4q+uHpVuGLxsLxF8cfILW2xXtfFT1s/byWAbP9jpSNHAp86/32/yKX
	KnnvrOTn7qHqC5vQH6uHJqpPer7Of31hG03QnafVTTFgcP8V/R27aQAdB86hSNK+YWIXW7/gXEx
	qTwWUOqMUp3JrUCJhgLE45sNOIFhzsVEW0yXCR+dCwKr01Bt8c2QrvD8v8axXieU=
X-Gm-Gg: AZFdTZdR49A3wYyQuBnebDsxWLyuDXslPHlK5fmIWCdhcplq8YwCfdfWVUz+Y8BrRAd
	GRgAX+UD+95/B53GEUB6pq0LKSedGjdFSMm3sCjZUaO4TwE83BQMCb3RhHiZWWtqFaIOvhqTfpY
	pFeAVbuFD/kdmSerxVNv2OcVXvUy1hwENww4pVmrDPHyf3P2pz5JljxoH2oslQcyclbIHBZUB9m
	i23F5V7dwzmV7ZMEjD2rpk6rZm1fsHu+43BBs98wEQcqfzbgJ3gTUjJuoSVwdnk4HYXx9kBxwwC
	7GZFbUN4WOV2gsSdU9WrA2PKNFHC9bunVRzFiiHamXc1n4hE8cI8iVyvJZHuEt2b5xxagi+EJ2b
	F1TyK58ZkOL5ZD8SoAN8LYYv5ZvNcKRQfWqVBWIPVg9MfgjTTVPWtlkJzy2IS5su0CprYN4/J48
	Vn9gHDjQME7DhZH48QM+RfH5lbMkd3giRYlO0V1BD9P5bi97mh4TRbaru+Ft0zWMAB6ZhWaTgIS
	6A0P+8A9qcgfJtJybLoTOp5HsfjZi8QkAVjb6RiCdJiM+oSuxEKoQzkO5ethVAGQo8=
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr15690649f8f.54.1798536515377;
        Tue, 29 Dec 2026 01:28:35 -0800 (PST)
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr15690606f8f.54.1798536514997;
        Tue, 29 Dec 2026 01:28:34 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm47907612f8f.48.2026.12.29.01.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:28:34 -0800 (PST)
Message-ID: <410ba1c1-221b-4cf7-a6bf-b4878dc6b05e@redhat.com>
Date: Tue, 29 Dec 2026 10:28:32 +0100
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
Subject: Re: [PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261228145434.47765-1-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 28/12/26 15:54, Jiayu Du wrote:
> This series adds polling temperature monitoring for the SpacemiT K3 SoC.
> The thermal and hwmon interfaces report temperatures for the SoC, VPU,
> GPU and four CPU clusters.
> 
> The series depends on the K3 eFuse v4 series [1] for the primary and
> backup voltage reference calibration cells.
> 
> I tested this series on a K3 COM260 Kit with the SoC information
> patches applied. Both trim cells read as zero, so the driver used the
> default calibration. All seven channels reported temperatures through
> thermal and hwmon. Temperatures rose under CPU load and fell after
> the load stopped.


Re-ran the load test on the Pico-ITX with this version. All seven zones
work through thermal and hwmon, the first reads after boot are stable
(so 1 ms settle is enough), all zones climb steadily under 8-CPU stress
and decay afterwards, and no tsen interrupts appear in /proc/interrupts.
The unfused unit still falls back to the default calibration.

No new issues found. Feel free to add both tags to the whole series:

Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>
Tested-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
