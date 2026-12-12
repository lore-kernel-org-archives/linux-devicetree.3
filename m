Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073101;
	b=TGeO+EjnDFTdzhQYDeDZG1kzKn6ZE3lfrHvklpCNDEgeYO8En78ScHI7sw/znV7VqSaA
	 u602PXkkl+dpa/V0XEKAQ/pLZ4MNSvLaonTdnon5GYq0VuwgaN8NslgbwU4mQvNB3roVp
	 z6eGivpfU47XBS3IRkK9rCn/PeKfMEK/pHf6Yqni/4PiXc+9OZ7dLOVx4JtDBXlwIqMW+
	 F7ep2tx0duuJGtXPcfgc/nbvcajsTRSyiW9X4ObWMVQ1ROcSXgdb/nujTzd1m2z45qYAK
	 xxuVC04P3rp7KhY6A6PFT0yuOWgaUP5SZtMDQiDkiGHiOu+B5fGTZx7Tiat/HgJQDag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q2WetvhXLq3ZaVmzYrTc08fftyRL6s07kLtDdpRkeZY=;
	b=3e9y2XGc/03HAkvhlN4QlvUAjPk2MhwBs4hdLwEKqomwbh30N1lB//8pdnrCRasFYZ4w
	 WTjilOy0u6t4sdzElgbME/Vj/nDBTIkPfKLh8ksoTnnkw1s4A5gIa70WmReJOAXTfwzkN
	 s4FycCfadj0vFgzUf/5/Dfk4y3DeSSRhJ/fzJkQFpWBK1yiNtHpn1+ZP7XRtSeUoploxI
	 VgDReK1xqmMLRvDHoiSFul2zD0AYjAu7hBfVTTLJyAYXqDMbJRZ/vHB307nqjcbqty3Ou
	 +9yGIKXNCsL+tLAncItKPVccJkc1zUjzpirnk4Ox3PLKMoynO1CvFb13WrdQTrvjMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttbpqWoA;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABDE606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttbpqWoA
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1991bec28so705779a12.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073101; x=1797677901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2WetvhXLq3ZaVmzYrTc08fftyRL6s07kLtDdpRkeZY=;
        b=ttbpqWoAtw41AnEPEvP27yUusCvNXrGZuGO8i+vY/vKetU+3Ef/haelUOcZhm/cSNk
         KO3rFdZ1d5wvlqVHqQ7hZuISpY6nqHxHP6HpQt9wcrCcQ2hhfhtlD6hyrbBl6SvP5Jwv
         wBV1aECV0T27mRI98l8rye6rWjjYMo+D9f/F8BF7E4jEhcLD6kiAxsFR+wSPos6GKwTk
         12zB/XpHvzM4XTZOi2vH6cHVa5q1jNYbdVldqX6lScFA7DT5gWPCZxBAZeEJ0ZdOyAXD
         djRELBD3E8ltsnCENmo/9Uxk23AEwGY7nReecA1lZLrhqH+p1Jt14M06+xrMI1zSuE62
         coVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073101; x=1797677901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2WetvhXLq3ZaVmzYrTc08fftyRL6s07kLtDdpRkeZY=;
        b=nlrOzwdQNr3Pq/bK0AxRPNI1uJ/8SEO+kwIM4SEkWr0xn8oIeH7sTxrGXjE3s/eJZb
         r2NANykjsH2lIu1A3vNNrFflOCgAru4U/a4f/VFrOUrrfMJFgDX1LkP64t/TXz9arw+4
         eu1DnrvTxljBTwgHdTlHu2J0HPAA2AWW3C0kwNSHL4UgD1hMEP4SdJE8JO4vC73gbc9E
         HXI/MYqFO/XVguhuHgRhF3QGYAiU2hnKcB1n5tm79lwfgnKll52jE2s/ID1hR03NGI6r
         mcgdeHark6IS0Ua6Nb/A7rqGAN43bl/K4fk4msO7pv9NvCeMSvUpDc9KvWyUbp4HgXGC
         5pCQ==
X-Forwarded-Encrypted: i=1; AL+hErH+v7ZXXKMDlGbAliVjzgqGhYKepB/WWy2zyIfYb7SSxrMbY3WE4+HUxW48fxzmqRIA9Wf1SatKOLue@vger.kernel.org
X-Gm-Message-State: APuU4Z/v9VPzcoMxQrYTHwOqVulJ8UL3USOKG/e1NBN++nwdUvFqtLcV
	EYTfSfWdpkpkF3sFzxPjiDKKLhMZS+gQpqTEKzmC5qcKA7afezgE55mE
X-Gm-Gg: AZFdTZeLjE2uCGqElzzrE+smAypUVBjEz/aLEBde6kCrxno1sS46c5wOoK0jTIeYqPy
	LX6H8Qex1msPBDuxTrNLEJat96Dqpkmtw62Dn39os7KyvnA9GjVRxDnc065oKQQQm6+OsPi185g
	slL2TC4vRv9PbapXwhQ5qVcVKCk6Xf5A644fdMyckIfHLVlwBTqy0rImXzgA6fpCZbQ4JtFIiZW
	m5DKutwmccW4TCbGsm21zIAAeaPf9wYCDadhDppJW0vtLNGkQyDq3uX36QRabvnStlYU8x8YrRL
	mbyQ/Xl0gvQ8z9ZZQvXFKv+qGrPF8tNxBXGlTLOPI4uYmNqQdx+gFpRxWnW5kTonid/23uryGtQ
	Y3vbHE3IFlR8ckf/h7x9ak4OJwSL7ixl9BE4vmdPjmvbuNzWRBpBuwrcB7xwOj/60IYlqo+Enfw
	97siinRL1AjBihGFAGrJTnI2AvGcO2AZCrnqFz0rFeXMhEEnsdhxK4dOMNhPr1jS9+8kjK0F9bc
	DO0YuhX2xITs29z4jxZ3XowTyWQeh+q6EDIEkfZ8i1yyn4BOYkTYZqumdGmEj3CFx1loMJt73Zz
	MuJmnoMzzSAbzJGrqIVNtbdUGZ19ktCHvAVGdoEdjobsyIjeBCnu6KYJDY1Mc/XTPRdC9ojqKhe
	kisDyBTc+SVCcxewO4tDwS7xH/Kf8MIExSJvouMcE3EeP65g=
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr515544637.24.1797073100529;
        Sat, 12 Dec 2026 02:58:20 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1aee95089sm30115a12.9.2026.12.12.02.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:58:20 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	dragon@radxa.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory with latest firmware map
Date: Sat, 12 Dec 2026 20:58:11 +1000
Message-ID: <20261212105811.3763110-1-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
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

Hi Xilin,

On 11/12/2026 00:05, Xilin Wu wrote:
> +		video_mem: video@8fe00000 {
> +			reg = <0x0 0x8fe00000 0x0 0x500000>;
>  			no-map;
>  		};

Thanks very much for this series. I applied patches 3, 4, 6, 7 and 10
to 7.3 and booted a Q6A with firmware 260916. HDMI and USB 3.0 at
5 Gbps work well.

The video region is too small for the Gen2 firmware. On sc7280, Iris
loads qcom/vpu/vpu20_p1_gen2_s6.mbn first, and only falls back to
vpu20_p1.mbn when the Gen2 file is missing. linux-firmware has both
files. The Gen2 image needs 7 MiB, so with 5 MiB here
iris_load_fw_to_memory() returns -EINVAL.

The firmware device tree has the video region at 0x85b00000 with size
0x700000. I used that instead, before adsp_mem to keep the address
order:

		video_mem: video@85b00000 {
			reg = <0x0 0x85b00000 0x0 0x700000>;
			no-map;
		};

With that change all the reserved-memory regions match the firmware
device tree, and Iris decodes H.264 with the Gen2 firmware. Could you
use this region in v3?

Cheers,
Kel
