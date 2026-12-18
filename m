Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589493;
	b=jHQ5DBJDjyEQvdWl4TRejCbjB3oJtWnX8C0OaPIEtkfDYqjaAuYoJKRh8cpdisY8tCfw
	 ii+VoNOY2BO6z0NbQOu7dK/vYufn2a0w2vzoDLvjoDnJJZXnE3KXBVYzxLw3+3kGnGRef
	 E3ct4aNbh07U2n+X29R7pVjGByfZZ1msZwEa1LuVvDXWF8Jc/3L3RcXbDHIwj3ERI4P7j
	 yY1G3jU9KMrs9ZvR5EjCe/f/CNIOL4rcyX2JLufPfNNsHyjCu8Njmo643h9/HnckMXXZz
	 A6JfYYkVxXCi62HImY9+Fj0ZuMtxsCxclaCqbJoq+PejeiAD78gW5XQSE2vT+7rd+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fPZhhTQmLuOj9oYP/BhyLHOo0vJq8E7vxFY2KbHAZJQ=;
	b=gX+12cm3B95BYwO37re56E2XURHZ9Uj7+gGwcx1lOqxgofPKmnZO5xtmoIZzFhnpmQpz
	 fnqWQe5xI2aO5cHDKRfhzRZmoERYh5YhrwMBTGOmPVdYUmuoNqTq4NwPuPW2iWs+pQswt
	 4HWZdM8THkZVMmEGI1i3peDmsdV5CLMprRIvYRWEI1/onmi2jyeRVaZZWplzd0AF9GpHy
	 Z6n6r2pnjIvyPm0JwPune9G+A+xDZgvL2bNo1b3Kr2TL7+op4pOpoE6Rs5PYJbRBxHr8s
	 GomXin1bK7veat2V5LXOznmJXyassLtnw4woekA9RHQz6G+wIO2lIpIsIry/0oYcWkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eQRJKB0G;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D012606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D012606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eQRJKB0G
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso817124f8f.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589491; x=1798194291; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fPZhhTQmLuOj9oYP/BhyLHOo0vJq8E7vxFY2KbHAZJQ=;
        b=eQRJKB0GU6I0ppupY6WLy/NpseRxRE+peik0M3P8olSDU02TOUzNcGGMcnn+1YMNze
         br5pk7BiHCnECkqgPslKWS6SE+9ccRXR3E7p2YQ3ovCu2YUBqyxk3bfWeBjAvKpkXDp+
         +pwJN+iOlLvu73wRp/GX+qrB4tOL/RaNiYXXsbx3DTyYCxeldssEoqbpE8wn1bg12URt
         DtAlbKchgPtbsEKjPc1nZwuF0VhCoyyHXsKhJtWVMAplBwhXDbsXrtODqt1UECsinmM5
         ungXpkpu99jjNaeXGN0L3iP3fpHlzjptQUmXdwbiA4JQdJm7gyCAu9DhJWGzieaYWoUt
         O73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589491; x=1798194291;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fPZhhTQmLuOj9oYP/BhyLHOo0vJq8E7vxFY2KbHAZJQ=;
        b=GZk/yrqlwWZLnbdEJS2L+7hMi4OM8MC3jfKNvG4FtOiqHphMq9uQBLhn6kv8sFhffe
         VvBvQCM4UXDDhQ/LKeM5qAH+3IKKhQnVa6umgktpJBCg2NwZ8Zk8YI7yLJIl4CGevCu8
         FiqWLN5d2hDuSueha0g34DhyNZ5n3GZ4FoMGwCoCRUh5FDFETsnBqAbpf3fSSM3wolgP
         X6jjq2ZXTYZAs3Pd8bf4OQ8d3XVHFxcZZP266ye++Xna6mVgzHUpKf3nY0Jtv+zfJnxl
         i3NzZDONmeRRkwcsP3xL5qE2KfzFzxlP2xlGahncwdWZKC8tKnLv8X+V0p5zabXo+9CR
         cYBw==
X-Forwarded-Encrypted: i=1; AL+hErEUSohiwpsjJbAgfzU6++vR0OLarm+n4JaOTq12KkiUXOJeHEPf3JQ3uOfxu7UZmkizbw1+Dn/FXv6r@vger.kernel.org
X-Gm-Message-State: AB4q+uE5akrrQEQ7ugyZZf724+2h3Q2q3LepvOAk4sWCBM7zdvoM8HU6
	5575ur8mlOiDbP8yQxl3vcD6gv+WzTRuDB0lwhfvdcdfW1n7oe7usb64dWFfBk1iMA0=
X-Gm-Gg: AZFdTZfiscolZXXbls0sVBCXJlGYLoUYF8rGppw6NMr15f01TGJWdLWa/Z+5Aw4dM7T
	rTLx2xiZoDoGi7Hof4/S1V/NxWrRoylV7if0Be/SoZYmB8gzVqLrdESg5Hv3+MrQbrCjbNfnxmc
	4Pn8wQeK4CKsDRa/hElWtkx+N0zmEYdgp2+sk6UBYukKij5W139wq3Y0l9xlHBMl8V8N84pQP6h
	diMJHTODnfiHCLjWNNqlZDk4hZ5Hf/HNaov52IFgIghH/kHYjcIu2aXyrLL1NZqzf8h3WYSFiHB
	bJlPVR6E8Yz+fj0URiTMh/z9AfGoFHvITOst/njSN8HAUcUu+4n+pdcw6d+/StRIPICS/7vVnf6
	Jj+afLYMYJigj/BSJuDkRCfhAIhymippaT/bIcuWK7OcoaUF9HZAkZ6dt4ys4Z3n6/uk4IhsMkz
	jNxGbzoZC2vNv2mfvfAhmCpZj2X0xUN1Rp36nq2Lq54K7Q6AuuaS2zUu/9YPM4TfbXSfwRA+zBB
	WV+4B1qQFnYDaEoCZaxtPFv5etFe9VkES7H8dkdPf43GgbeLz/rnyyHn34U5dOcNHwGxyBI2Ze2
	uJk32YOl0CwjWgIPinHblivquGywLTE5qr3tg7+aVUq4PVpn4DweD2U3W4YE2yN7isYKAGc=
X-Received: by 2002:a5d:5f45:0:b0:4a4:14db:233b with SMTP id ffacd0b85a97d-4ec1c92bf77mr8618771f8f.12.1797589490708;
        Fri, 18 Dec 2026 02:24:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH 0/5] arm64: dts: qcom: sm8650-valve-deckard: add audio
 support
Date: Fri, 18 Dec 2026 11:24:44 +0100
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOwJJWsC/yXMwQrCMAwA0F8ZORtoK5bhr4iHLIkaxXU0mwhj/
 27V47u8FVyrqcOxW6Hqy9zK2BB3HfCNxquiSTOkkHJMsce5TMbozz4fAoryg6ogLWIFcwrKJPt
 ENEALpqoXe//y0/lvX4a78vwdYds+yBa2En4AAAA=
X-Change-ID: 20261218-topic-sm8650-deckard-audio-620ecad32aab
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2769;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=XIMpzClZ4FGHR/bnqhtb5rPZF9yETxsBP1RDC2P7490=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnv8qUqHn5PZzCxuhA2KoPcg0hqrD1Tv8L/2Vbq
 nrcourSJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ7wAKCRB33NvayMhJ0cujD/
 9/Gemq0OcFJc91GjR0Q3oQ/1sZZKNyJ8BdhNIjNrxTobp8cJ2XJ5U/ZUXsKrehNSE8vDOvKoWqh2UD
 Yy+JY3xjOeMrnO43Bf522LvXckQihsjx/HKLizl9yetVaRZWcFMMIxerZpWUVqf/+LDf15qpivFuYD
 Vsm6gWtnvfPN1AszsL4yeJYn9bTYrlpCEBU+Wu/erExKVUW8j++NRWaOchQm8vFXdFP8lgBVmK1d1U
 akls8Kyp86CsaXBo3c3k9pzRReHwxrU18yR0rOTu5OKbiJUNh/fawACXJEF6xH4+gZeiGAVqehJZj4
 ghoxpf3nPJ9n7zqngxB7tTTdD0BSgAe8JPNjWoheJjRtJApkMjYw9xCHnPpJuAj2SGl1PB3IF2R4zr
 M5dqumyGEbbDufH5WICerzahCpcTy2oYdMaQkKfhBVyH+3roxgp1jXJ6e1k3JrbAMb5CYlZkE0arXA
 IzZX7XYL/OQeEgZERPgxH1Yt9CB94gbcan/s7N0U9rSonB/vXY+Qpi8DCs7lb8JkRRWF0YpJSzxcBU
 rYGCQHZU9bMZUfRLCZ0HY7a//72/fyVj2VPJU9Burc8wZXjgGHTgHHZnHkGEw6hLd+Rkn162sP8OLJ
 gHOifsZmGYTKwNJl7oH6gST0Dvpd6cggzTim5BeemzymeMbFzWDNXtwvTi8w==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The Valve Deckard plays audio via 2 I2C speakers and records
audio via 2 DMICS. As it boot via EL2 without Gunyah it requires
handles the audio hardware directly.

As the audio hardware is usually handled by the ADSP started
by the Gunyah hypervisor it's simpler to move all the Gunyah
related nodes to a separate dtsi which will be included by
other boards, and the bare sm8650.dtsi will then expose the
lpass disabled hardware.

Bindings dependencies:
- clock: https://lore.kernel.org/all/20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org/
- lpass-cpu: https://lore.kernel.org/all/20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org/

Runtime fixes for lpass-cpu:
- https://lore.kernel.org/all/20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org/

ASoC mixer commands:
amixer -c 0 cset name='Speaker Left DAI Sel Mux' Left
amixer -c 0 cset name='Speaker Right DAI Sel Mux' Right
amixer -c 0 cset name='Speaker Left Digital Volume' 120
amixer -c 0 cset name='Speaker Right Digital Volume' 120
amixer -c 0 cset name='VA DEC0 MUX' VA_DMIC
amixer -c 0 cset name='VA DMIC MUX0' DMIC0
amixer -c 0 cset name='VA_AIF1_CAP Mixer DEC0' 1
amixer -c 0 cset name='VA_DEC0 Volume' 100
amixer -c 0 cset name='VA DEC1 MUX' VA_DMIC
amixer -c 0 cset name='VA DMIC MUX1' DMIC1
amixer -c 0 cset name='VA_AIF1_CAP Mixer DEC1' 1
amixer -c 0 cset name='VA_DEC1 Volume' 100

Test commands:
speaker-test -D plughw:0,0 -c 2
arecord -D plughw:0,1 -f S16_LE -r 44100 -t wav --vumeter=stereo -c 2 out.wav

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Neil Armstrong (5):
      arm64: dts: qcom: sm8650: add the LPASS audio & clock controllers nodes
      arm64: dts: qcom: sm8650: add the I2S2 LPI pinctrl definition
      arm64: dts: qcom: sm8650: move Gunyah related nodes to sm8650-gunyah.dtsi
      arm64: dts: qcom: sm8650-valve-deckard: enable audio
      arm64: defconfig: enable the SM8650 LPASS CPU driver

 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts      |   1 +
 arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi        | 817 +++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8650-hdk.dts            |   1 +
 arch/arm64/boot/dts/qcom/sm8650-mtp.dts            |   1 +
 arch/arm64/boot/dts/qcom/sm8650-qrd.dts            |   1 +
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  | 102 ++-
 arch/arm64/boot/dts/qcom/sm8650.dtsi               | 962 +++++----------------
 arch/arm64/configs/defconfig                       |   1 +
 8 files changed, 1127 insertions(+), 759 deletions(-)
---
base-commit: e7716406bcda18683eb3d343e282fde8a985b5bf
change-id: 20261218-topic-sm8650-deckard-audio-620ecad32aab

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

