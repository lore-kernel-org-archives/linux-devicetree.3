Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079775;
	b=p+qsFbh/fuDn5Em9YNshj9/Hw7p5/5Y1XQWpAnHE02fuyf9cg+3HWx6PvjSGHb3AUkJr
	 H3sf+ipZhj2sPJzYj8SoBLwuReSLLRs2+5A26N35fA5i2iQq496J5c3Y6yAB1WXFH91CF
	 fcPKtxhTx/JjHUMiYEs2o/cnbgMgAuwWDYCAHDqfRy9Nu0o62SF7jeK5x0Y/eg/R0GNEF
	 VRIKmHyiefmrJLeBc3wqZNszPph12nuHDHWXxZ6By/YNwzMnUFb7QjyccO00sg4HsCwma
	 RsDtz7ApS1Q4K/o/ZJnHEqKytu/fiFqy6qqy0lEsGBgrwmIrzJm2jdlhkwmFKiXXHWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7I4PhptZfklTsQzzfyQzkWv1WDArl/+gs3cLPBuFVSU=;
	b=Yo5UXCjqPDP7xIb/BLcxCz67uAtkv4IT3TDYKzq+Kcf9g+1gX1CIy0Hp60YBWZReYRYg
	 mXkoB5vapSuXPStA8WjwMBC2iDHE/Za7VIOYCUvJq+xk9DDKYPFN/jbDVsmyPXZyzWy2f
	 eGOcUIydpVBqqdkbxQz+7Dw51NYCSprEJLg4LXdjJOvSawHGo/k0hm1rUWgo7LdecGJPo
	 Fia+u8l8uG1jVdKS3gxmD5udsVFYu2n1YkajGE+QxSj4NuYv1kTpxxfjQs5MjVPsd86MD
	 8z1JVONQQOKjHR6EmC71WNEoaXL7li1F49bX/W/HEZo6gAAKl5iO1azQHQC01mZRdIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RV69PXR;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB22F606A33C
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB22F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RV69PXR
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ae474103so283314466b.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079773; x=1797684573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7I4PhptZfklTsQzzfyQzkWv1WDArl/+gs3cLPBuFVSU=;
        b=0RV69PXRKIMzUBU0FMQoDyME4oSoFuFEPCKlfHnVxm4ktqbYis09kBS6lebUlUIDqm
         yKTLZxW8Q9gCv8gLKYiy+/IMfybCrNOa7mt+7+puNCa91XaWzhy9rVKRWHQD9NvKqIVl
         ieDIw+d8t4pSI1zRbN4v17VFAEQPxgdAj80fVvF7q/WPc+OKgmJG5KixSNcksLlSoVji
         9wU6mAbkZdVC8X6JX+LSRtVoLlqLGgXHHZhw8kbRES1acRvYpnaNZDTsfkVOAB+D+twy
         HvngKaw+pKNfAxzkfv3LsXBW+/lCH0Fcuh2MHwj66T5e6VGem15h4RlpA4ZWu9WdyOt6
         gfeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079773; x=1797684573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7I4PhptZfklTsQzzfyQzkWv1WDArl/+gs3cLPBuFVSU=;
        b=fYx1AJYPpa6muIWk3a07GUwRnQ1PI2/XnXezEtPvDgSH5ZCW346vsdi257FoOgPR52
         azIZ6yJqTelBlOmOwHyChO42rjODi8w4k3ulEKd19N3Jh8HL24v+K+GzH2FRsLHG9k0I
         kLAne4Y4JHnFeNp5VSmdWlk0/xGCSc/+rPf9a+ykrHGR+1ZXdzVnptoWwafdr23FGMsI
         StHewE7RFsu35RzfBLbeC7S7PoeOkXEzXNeX7rtQgtU+VwS9h6JLR1xnbwOs1BQDmewW
         ePdz/3q2YS7cVWYxwpdcu+HcPijvhZhWL4iOFG6GznDdbONt3crAJXrsb0wpJyc6Wkw9
         +I6g==
X-Forwarded-Encrypted: i=1; AL+hErFSHxeHxeYCv1kv/D2lZWCaG/drkt8FZJeQX0q/uDjp1VjWt+s0bHH84pInkmaX40ZtsniC7CaENBdg@vger.kernel.org
X-Gm-Message-State: AB4q+uEno6xxfqni0ZDHyQ0LZioWGpXlxEwW/q3Bp1Oq9nP8fHwx8wdN
	8OM/jixcA7fVxN3J6jnGbLg6pkbQRsKQBMFxaY5kDnKQwoePJeAL+D7v
X-Gm-Gg: AZFdTZffBfI4+yKSjoJcYT3mSjKE92G5fMRUFm/cRsMsO9DoJpkUDw3f8le0vwIsBi5
	L0c70RdAsZ+bwdHgy6BKYqINdDs1RWJlIwV5JdrhleJ0HxTFqIt6FxJi5AvOVwOCtLyPswKzmW3
	j4fStd8+B+Dtg/9VlgHV/zvfZ1IPJtmN+C6ljQafbOjDxUKb7wG4wfGaf+CP6MFOHJSxyonEqRW
	sgsNDPEJ82ulHM5yoQZ7U6sJVBMrIhTWWOtL/5VMfLRzd69nxIEZpSH2Fq6Qw7I39hW7i9YkIXt
	4ulZtmJZ+fi50Nsdn4moipji52m0qfCEYxSQp0m1a45u8PGhjF3YQfmgUaNkrVnqH1degxymFCR
	SUqZ9WdTL2iG4NPqxMe4Jk/uscZuEzCrkBj+r+1K1ibw8eb63AXVJJ0UPHXdxj2z6M4i2tMIvSS
	wKEZyCRQ021tWmpYh8rM81cAJqRR7qB04QLrhcYA1tHT5xT6QABF8dFW+M4a1Lw5sMXbhQD7Fv8
	veREUIOIK0HiYCtIh9Dpr+19L7Bdv+xBLhY++91TM31rQt3gQgctIcYGT4nIQsHiQD+vG7bb4n1
	FrReCAvUsYpUuOZm32j0clyg/IA=
X-Received: by 2002:a17:907:3d92:b0:c55:9f2c:c345 with SMTP id a640c23a62f3a-c55f384aaa2mr56917066b.19.1797079773036;
        Sat, 12 Dec 2026 04:49:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950064sm194601366b.27.2026.12.12.04.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next v3 2/2] net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
Date: Sat, 12 Dec 2026 13:49:30 +0100
Message-ID: <20261212124931.1492703-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-260479@kernel.org>
References: <20261209080642.24787-1-wafgo01@gmail.com> <20261209080642.24787-3-wafgo01@gmail.com> <sashiko-outbox-260479@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I took all 7 points for v4:

- sysport_dma_stop() returns -ETIMEDOUT. If the DMA does not stop, open
  and stop do not free the rings and leak them. hw_init() and probe
  return the error.
- RX: if no new buffer can be allocated, the old buffer is posted again
  with sysport_rx_post(), so the descriptor status is cleared.
- RDMA_PINDEX is read with readl(), dma_rmb() is gone.
- sysport_umac_reset() masks CMD_SW_RESET and reads UMAC_CMD back before
  the delay. The TOPCTRL flush is read back too.
- sysport_stop() calls netif_tx_disable() after napi_disable() of the TX
  NAPI, and probe stops the queue before register_netdev().
- The stats use u64_stats_t.
- Kconfig help names the SYSTEMPORT driver.

Wadim
