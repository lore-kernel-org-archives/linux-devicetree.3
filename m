Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184216;
	b=T2wIKDT+pnnB+GXleeFUVdb2NUOpziJmmsQ4mSCEX6wBSjhiiD8t1O+QiqL0ORDcKmXs
	 0RHMmK1/ijtMt0+1yJfw180+k2BatiC36tslOMkqfgiaXGizhVFm+5EvMk87JSf7gWsK2
	 gqAUipcypMOCzgskV598b+/yCnIPYNm2k09dqu9ufWk1enIQvroHQWpb+vH9hTuhaCelc
	 mm8EEfXVkQT2Tl0kgkyUq3QIYJrqheUMHBGIPgLwEOFAV7uUFVAUOSIUNN8D/fE8Kw7XB
	 UVfFh74pN9vqyEH0auIFdlCHdprNk+RSOkc+o+qbsQ2LeOFz0qCXCrAMhp9EKzxl1Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184216;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
	b=azr1voZiMIiC0gP8e1gtKmvjGI3eczSp4OC1cpf4kAe6s90RuUOy/j+32hDwf3YjNowP
	 q7Nf/+TvZgS8Nl7SwehXBdKYROczOCk/ewIviR/Dbwn9PgX1lSnHi4tfch9E6g/2r1Rq5
	 Zr9cmlGCRryiBmWfj55Va/3UyYz3B6kz5SMiITYBRe8DfIRHnQxSsPQDDA9XkYHFreqBG
	 BwElRo4dhN3bzF1XgXQP3nyKb2+SvQUSuFycae3huYF0yc43vFzI+Dyd9eZ/PdP69w7Ig
	 nPjDAnai+IdnAu46wI80/GL2jwgztRWNnsVR3l696jxVHly1Bq9JQPTMd8pjrl3kekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="XvPjZo/l";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cev4j+4N;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44473606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44473606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XvPjZo/l;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cev4j+4N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
	b=XvPjZo/lllWMe27VU177tjej3YpOFA2CCDBO32kNiD2QxRVOP9ayTAT/S/ZHDfPscXGqKQ
	BPcjMY727qqdwjjvghEqoswtzfWt1+2TwVrvb9YkCrIkHgpCzQ6lOXx7C4wNhBpSZO87Eb
	O1hRN7Tf3DojvmaJHtmEkvuscMvrBo8=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-650-EO6lnipQPYKhqYRYXhteDQ-1; Sun, 13 Dec 2026 17:50:13 +0000
X-MC-Unique: EO6lnipQPYKhqYRYXhteDQ-1
X-Mimecast-MFC-AGG-ID: EO6lnipQPYKhqYRYXhteDQ_1797184212
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso22703495e9.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797184212; x=1797789012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
        b=cev4j+4Nsw7xbGLShJ5Ne8NcH8ScaJn7y4AiwofNW2/ffproZAwn6LtEthD17HI6+h
         IWRf1rtjqTtXFc3Lud18Ic4XAtMlCquexrEKHgA1o8SY2wFQ70cJLlFTd/DQJOaZFwxu
         NLPMjgm5yTh6B27W6cZg2FJ1B/T1258a04h6bWBvszom0U+qmf/AEUlQNkLc8ym253Un
         bjtFFjGVdV10zPOcFh43Gm0Y80JQjzcRyfAoywDcIuU14eOZlEHGf4Vqz4dqAmt9p0Cj
         lAJs08oZOAy8mkFkb/8zOf1/vXEjQb3ta+ZlooZ+wX+E0laP7zPVO/TT8hOQ+VB0wp4s
         l7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184212; x=1797789012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
        b=susoxaDuF9i161xkUWEYaNbH3HTCRprGccxjlnpQ1Ct6PbSrfY/4wnZQ3hTMh+jRlK
         Ox/bGqr/iPw6YKH4+fmu1CsuqpP08I9qiHiBXapBBulZG49ftIV1xO2PzJAjEwPPlWhM
         L6f3ht72zbAsXcAXE+FBnwu9rtDMW4WC4HvuxDnLR1FctVvGmVGhmnFDKuWFV6LUIzir
         5UbZ8HfyNjZcJ1Fm+B+rVTXf9PpCuqZ1RWOJSJ4SMvKUkwiAPPWK6pJ07p3ba3KbANCT
         qA8KEouLJyE9jaNDCXSh9HD0kZM3EhUQJ2ghcJZvatKkYBgi0eB9jG8Vr7qddj05AjDJ
         1vMg==
X-Forwarded-Encrypted: i=1; AL+hErE+b4aT9dR9TwrKCJ/iX5CItx9svrq4gpeu11WVlxIaTjWfwRgPjzekmV8aTsSc/xnvmzlSVf1iVWOg@vger.kernel.org
X-Gm-Message-State: APuU4Z8WpD60d3/ttodbkyB+GXlhjMmshFjZDNXDQ/h5CrhJLI2WjUfx
	AZWyrc0Qizp8ymEw95onJC5tyDcOpaxSrGAPsuF5cQJsu884JH6p2yH9sFBcovy7mqC6z0b7cgE
	kbDRSBpBW0AbRd6heJiaJ8bWnTMTFCPJw1/MaA9JpK9e6P6KywDp3YYCGhp+8MJo=
X-Gm-Gg: AZFdTZeGeIEIlJ7JNYRv+uvDXA/MlRvQzW2U33KZVY3MXCfWTQ4eX+v1O/Fbt10g/VF
	e6YUCPL4r/6kQxVhLmefGkE6JpAAiDw9WUpwmyaxUaADf8VqR2Iv2GvSsPTR1So9c32wt7LpDJ8
	lu+uV7AAMjP74gP34ejtWxpMBk52LdTZon0Shm96e3PG7KpuLF7GUQ/6WrYtrzc3aTAZIjIF0jo
	+KRa3FNfIDcGq/o4MY1uFEiCFJUPGp7FuVc43iqk9UDH5AeQ2xJ6cAZWUvuxktAeE8oSetCNGSw
	UG36Q/1GR7EloQmwKhvw2wqvrGCJBZPGcc6hzvkCDs5TJjGVudFCfUS5tqXB9GGtmv6Je0HocZy
	gCv8+NPryIWwxZWS9vmnpVcMciVCK3JoVhM1O3px9P3kp5NI+ImG4eLHj3yllyH9UFPCxGcpGoy
	zlBK/oyaEQfTpH+lfo2MV7VAj518E2Albqit4GYNU1ZJZFmnLlW8WEl4GS6WBxqvDK3Pcd10vha
	6k2YfoW4cYjDsx/FVuG20Q9//X0etAnbW/3jom17bT9KsCKC3M18tVX
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr67644045e9.11.1797184212287;
        Sun, 13 Dec 2026 09:50:12 -0800 (PST)
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr67643765e9.11.1797184211948;
        Sun, 13 Dec 2026 09:50:11 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm209612775e9.9.2026.12.13.09.50.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:50:11 -0800 (PST)
Message-ID: <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
Date: Sun, 13 Dec 2026 18:50:08 +0100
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
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature
 sensor
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org,
 alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com,
 devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu,
 srini@kernel.org, linux-pm@vger.kernel.org, spacemit@lists.linux.dev,
 krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org,
 palmer@dabbelt.com, troy.mitchell@linux.spacemit.com,
 p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-2-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - nvmem-cells
> +  - nvmem-cell-names
> +  - "#thermal-sensor-cells"

There is a bit of a mismatch across the series regarding interrupt
handling: the binding marks "interrupts" as required and the dtsi wires
up IRQ 61, yet the driver never requests an IRQ and the Kconfig help
text explicitly notes that threshold interrupts are not supported.

Could you clarify the intended approach here? If hardware threshold
interrupts are only planned for the future (or not going to be used),
"interrupts" should probably be dropped from the required list or left
as an optional property if the hardware line is genuinely present and
you want to describe the hardware completely in the DT.

-- 
Best regards,
Iker Pedrosa
