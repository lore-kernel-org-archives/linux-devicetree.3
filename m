Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589496;
	b=Y7XhQwnXy+ezaSFX9HWSi7omNU6gyb1jLdrrJhAwNs1EKHjwkRHJD6Ixv5OrDqXIXloS
	 JEuXrtu2mCZi9qxoCuRRrF9E/f6e9fz6+f61eA2JrkrULd5vCj49GVAnHeT/uTAmEgv4i
	 z3gBABvqAvpOIftNFM4euHpzEsk89Lk/FuQ28AqI3wqM8EamnX0WMYKvmhogtXzovApIR
	 B4u2Nx4fmIg9TsjgBeNJ64wS1YBPoS2Mwvd6DGIIcanpfif+PQBbHfhfmlYQfLiw2HizN
	 XHYuNMWjIxobOavt1L79RlNp+WG/zxZRDTWk9OKNtxvroN7lGYUuRu14lRktQ34HeCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4oYL4pJpth4b6q61sdfkkxsesfcYsa4G0K7or17InWs=;
	b=heFDl9mWaHe8836o7UX6Q3wkTe5qZfEnBpz8+/34nGN3wy6xtcjar/sz6v0dWibgtjza
	 MBZsZALTfnpqV/K/SOClUqt00XwEIsTjSfCcRNn2oUrwymwZHmFKVzof0SCKj1qcGPyEt
	 O008TAqqBdjxYdawChoSuQH5ZFUgJzYkXaMmT4IrckzaKhdM9I694GRvf2C1vR2D9R8uS
	 0sp2b8ZliO5jRFlfcR7dT/5R03SX7lT9b0Sbpn+Q1qkvgAMYM3rceUFXKXelOxBJNA5gS
	 hQbntiQSaHx0zz4u2mNclFE35uinDPWAzTcRmYOdsAHOU+2r7Skgvyp/rjAF1IK7FCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BgfrLx8W;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299E9606A68C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299E9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BgfrLx8W
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so15408105e9.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589494; x=1798194294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oYL4pJpth4b6q61sdfkkxsesfcYsa4G0K7or17InWs=;
        b=BgfrLx8WP8dRimthjDp06NyEJgkHdCy4/Yy+T37fqKCdThD8k5f2m4KZXXlImOwEvc
         HMykdhIfTH3FWyv8fB0N32lIHmLviiNJRwpXNAdg83TTwKGUDVqqcMhbpHzjCNAX5Dao
         g9WZZEYVHLbiEo5QSQZZWhFXPf1F0+XnhQ+cZS29+UlX7DYy7g2puGWyLQj5Ln1xbc14
         Pjt96pzq9ty0h26ybiKG0SS4n5I8/MuAboS0BrQfNZO7YNjGni3xkjJtyV6dbynxkjtq
         6xmAtmDKtd0wWZaEUGCVCSA00s/XQr7TZzgwJsdqoa1IrdlzKcquiiKSRQaaD+wy0Qmi
         sBzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589494; x=1798194294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oYL4pJpth4b6q61sdfkkxsesfcYsa4G0K7or17InWs=;
        b=agUxXNmqxWRAI+4GNoOoZFyMEi1S/aNYIdP3RerGI8E9xialazC413TGSNy50Zgl9M
         JqBdjC/1+NzKKz38m4J5P6r37KkcBa1QJmPtja7VqR5Q2R5lvnkwI7buI07SoeExNjuP
         J1C0hdr92ePJxexDlVTsU15E+4MPayTOf2tV4CP8q7LfYji/VqXC8XGPdSyWDemAFUUH
         DvD8xfVl14meYS2fUViYlvrEIV94veOAgr6kBphXOy9QWAMuurvtaiTfiZCiQrHL/IvE
         LcpJRwJ7xVTPDoeCtBNYtd5bl+GBX+ahM1SoWOrgAnQJ0No+SZ27CIbxBxCB6EQkKAOP
         LzyQ==
X-Forwarded-Encrypted: i=1; AL+hErFEEfNm/pRyRZFcvq0bnnFi3H/LmtcmmolyGCkFPAIFWahDbka+iDHYgSkQ8HCqkq+e24r5x3qa5iua@vger.kernel.org
X-Gm-Message-State: AB4q+uHxyDV911VMrq5rSCalmRFVnO0kUDAwfuf0vx2Ag/BHdViSWjts
	BtAg9lRCfXoEZKllmM+Jw/olKqaEuXDvCzD8jn2jPV3gaS9IgX7zPgepBaB2wW4RDWg=
X-Gm-Gg: AZFdTZeAY3wwHD3+a276eV0OqWvK5Xiele7LtvrEqtDXciNWUVNYxxkDRtCUcHexGAk
	W6RC6TJ53J29ECZWomdqn0ziJSFXYj55QWMp72y5h4XDqKSA/e4EJoTrv/i5frfMDAJTwsgoYEt
	MBz4tB/ZEARsGms1r5+ZSbbFfXg3ec26yK4E/TB7UXOj0kQbJTJc5qCclGPBxPHa3bh2/5LrdeV
	bZ1cXkQhE31hlKisF4NmHtN64NOmcJ3EwwQ1u9+eesLlMLMzRZsiNVB4Q8Vn4vg1RjWUsQguhOY
	RnBi0kO+oVgVPfNgnCIe/6fLI5VXb5RAVSF1yHylX2+V6Le12+nEagdwftY9JhgUIl74J7HZhCX
	lID4ZSLXzufMGwDsG0cBnRPduA+VC/lXFPQIXZnj7Z17zFZ/8he+7kRp/4CeAZ34KXE+azILBau
	uJiLfo1TgPKz21qK4AprNDXYETyfoxbH9eNdrVSKrHmnB9/BLuVrceK0Rbwz/H+PlcZJ8vhy0cQ
	sYVrlegNihQ7VGlDGRPsnNAI0ZAPBafuW7iV2qDDmj/GoOyLa8ttxTWORbOLB6dOGkZMJD7sHnS
	1ClZUaI/fsiZjodKJTCjE+NzogjLOkDrPIzIr5Cg/yx96nua2pTfV12dpzk8Q/g87oZ/YkECTEz
	/en2H4eOauefdxK90
X-Received: by 2002:a05:600c:4e86:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bd9df44f36mr90377535e9.4.1797589494374;
        Fri, 18 Dec 2026 02:24:54 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:54 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:24:49 +0100
Subject: [PATCH 5/5] arm64: defconfig: enable the SM8650 LPASS CPU driver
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
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-5-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=730;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=S+4t0d1B9wjXVkRmR5mwv1sHFFPKEgvLt9SDFl67BQQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnxWgq79wxK1DAFkHS4Fjl2IjNiBdGehPnUlnxe
 bvLEYAaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ8QAKCRB33NvayMhJ0T9pD/
 9+tdaWeDa+gcc/TV7PP4WU1y5wei0vbHw9IdjmGPSLzcVKhQtgLU/oDj+J2nNjmjJOUJBkboMLT4FZ
 xKGp1P/d/ENMYvtSSweOysEVdD6er4kswm7tPvvZzkoy7niUVSarAa7/Ec7skBKBv4VpcRVKJgbzLC
 jS/QomYP0+Ah4hDvN1YXtWSeuF32R0IvZ7yI5EtyWHogpssmQaPnIhXxIXYX1xLDEBFY6j6Na7Phs1
 BU9CIloM1z7XeZVrvcGNrIsle5SxWvNvswIe+pZDDvf6jsxk0VofjCwIYvEHCPvPrjz5SsgUJIdTku
 Iw4ypmhJB9JAl5fqthGoir9JKhl47GtoxGuat6r7TFCJQoHiKkZcCHmbKM+1AwbMjJAhSwnGn3crbf
 ss1DbbwNPYTJ2rUvZ8H6h4w8q0hg+Da3gJW2ZxmvsqOdIo53atsHjSlZYxwcL4rpe/v4qeNegPBcYT
 7bn0A1PJcI7ZuyP1ROiekrOps7nU8tSOOZC33z1oGkkVi+JnW7ag0rfBNmm9hC9+srsbd8VgUDM+57
 UKvq+9jGPW0Kk68d63dvyBvGXTf+krtSudjuouQ8ElNduw7gZ8lv4LMec+dU+WV7rwinCI/mNarx4g
 DaVs8bh/4GvA2e/t6EURmi3BxJzySV2V/RCYqfMD5Obbn7yWaFsmCs6c0f5Q==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Boards like the Valve Deckard drive the SM8650 audio interfaces from Linux.

Enable the SM8650 LPASS CPU driver as a module.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..e91bb895bdd5 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1130,6 +1130,7 @@ CONFIG_SND_SOC_PCM1681=m
 CONFIG_SND_MESON_AXG_SOUND_CARD=m
 CONFIG_SND_MESON_GX_SOUND_CARD=m
 CONFIG_SND_SOC_QCOM=m
+CONFIG_SND_SOC_LPASS_SM8650=m
 CONFIG_SND_SOC_APQ8016_SBC=m
 CONFIG_SND_SOC_QDSP6_USB=m
 CONFIG_SND_SOC_MSM8996=m

-- 
2.34.1

