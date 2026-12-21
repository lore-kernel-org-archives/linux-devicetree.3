Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837661;
	b=GocE0Rl+k+Page75vxkRqwHke23nIJCpxtxb3dPgmawGmAqY6oTGhHqnmjUW+eWQJKPe
	 c9nGz11kI8dDFZNxNbmc0wYQbJXXJFNeVwViM23+03QUCGm6uggJB1WO1UpklPou3FLai
	 7PtZEUNg64HVx4sAKHCMjTHV3KPb4PwCZsSrncvPvZDYaUfe2j1bhTxxrZ0oCZyvGITqt
	 yEWT4vpsLbpbcSd18veqQxa6tE/Z9DN3hHAjv6IhYqeABSfb5sC1BRoMHcpaCFBN2qzyS
	 lgXm9h6xaXbdTfP8SEAE2c/0EjaSWN9eh5txuHGoIEgEQjf/6a8jF/0wP78QE/nJvKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o1WVkgAecCCS7+yNOvHA8k8pEv935n/qXYFOk49oYaY=;
	b=Wu3XlFmf2rTpGopc5syRUClE0oef/6Xx4JFmPTOI2TTRnXVr5msooeuozNyHTRvBI2NQ
	 TB2v8vvN4Rufj71yNlhOF0nKZ8Hg4A8eDvfTTWS9LziLZd6Mykn2WPiHw4wz6QQ0mcpAc
	 Vf309LQ3z1fT0LJdWT2WCCMWH2Duef0KKCxgaCUrnfhpMo8ynrLzodVMy6y/1jKgMIweb
	 ue/ZR3B1nxW14SB2Lv8xQepb6/ISLkChT2XdQwpyURZA+00dhRRLzVKTX/NrIR7yQEk5g
	 sWzfccAFu5AKEoKc1Qd05rL7XrdestSSO/UA0Bw6I3zQq7PeBiZcp0QtachZeoU87pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkzygUEN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F51606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkzygUEN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso5321145e9.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797837659; x=1798442459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o1WVkgAecCCS7+yNOvHA8k8pEv935n/qXYFOk49oYaY=;
        b=HkzygUENCnfN6o8fDBwhgBc+yShnvL9QQ8wXBI3StZRgOAMbht0B/85bD8vzqLPXbw
         pjrjVFVjewAOWT2qiCRJxuuqgOQ1qpGi/OnOFiiczNlaEj/Ufgfq6HPlr5RXW4MFBF5H
         jEfWV5aMWn49N0R7tEgxHAcb3z23166GMUgCmzXrQOqkBmb+rZYPYDG64zmlVRPVmjAd
         QpyhhjALgvPVCFaXOc/pjQAB2I/IgkVYikN/4UxwQuqtEq8roFWh4/yeRwtcqPWq7wa8
         L2AotFnUgOmdCtbT30n29AC9F2uTvTQ5FuZ0jvAVFVShPd21l8/X3S9xWCj8/rpVYtWu
         bFMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837659; x=1798442459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o1WVkgAecCCS7+yNOvHA8k8pEv935n/qXYFOk49oYaY=;
        b=2paVg2R1/3F7tByCppxoDgEQb76+6dw6j2/gTZR8lZlwSkCS/IIWb2JUk6NdvO4Q13
         HHjIVOcjZo8W7eDIHG8ZfYUHYP9vGcLcRrs+Ieg1U1BKhOJGFR2pwD0FJlZYuxL/CtI3
         y82tidCJxiOSRyw1XgUWe2w8Qlr6K+yr76go2JF59XyjiW3vvcXMzW1AxgcMkMwp0Zn7
         XRMR/z6VACGiw4R2n2mAzBuHhrhlfKP9vTWfN/T6aRPmwQW/YnrDB1b0fnocEEvYBuEm
         G0hAPgxmC1U0hJ4XfRvWLgz9bLLwcegx3UntfrZD1TrDiUMN4w6lDpOQ1uRSnTqwNrHU
         D6AQ==
X-Forwarded-Encrypted: i=1; AL+hErEBVVm4mJZeU0YAufKpsRM3FbTxflSle2pN327lSgVnQqzhKY1/ZYz9zHC60OujTOcu05XQXQI7XBqk@vger.kernel.org
X-Gm-Message-State: AB4q+uE/Ppa0MCyxZZZWv20v89eupmaUaqVTMuMYQ42KsiA4gPUymrXL
	FNQufLrk2UPf+xa15Jm8oX9QHMJch6HxlVJQAm5GhoABa/XXSVQOm3aw
X-Gm-Gg: AZFdTZeTIc+8tahIUJtD8gymX4bnO6BTlQH14Za8G7QrHCqjiw6ayczDSz/7JooOof9
	RUpgyzM1honm4mq9TR3euJtCgVlUst32ZDVZBqA1EYUucjT32BOZtSVTn0nNkQ/4JiOElmssq8K
	xKOCjXXYT3+IECuJ11+nni2Ocz8ywIFm5YUZBnKbUhQofhFPh90QoSVFPLoCBKIZqrc4f+yZT2p
	MqrNaf4OogUSnvBFL6ngELr+HgdbMTXKiaRRfjMcgsEhgJEC5oxEJTIv/Z9j9GtjN9bLwZxX1Fi
	LPO6eaGwSFHblYH5H5uUknxCHuyeG5wx3rnqHUUlXIDZjhK1tQIVfORpD8RRMZyEMVNmLW1UNip
	kyTt/XghczBXR3PEeavoPaAIVrV5A6cC/ShR7G/yEtUSvDk1tKGTF7HacClGqrCiilS2mBFHcvx
	u/6ie7miUooSBSJafiNnZr108hwTeTE+8n+YfuHiVLuLdofSkEtnccNybeuZEBBNa6/ZsyzC8in
	HMnpAMVFJlYjdbzujpeaPXtap1xNvlkfMeSgUdoVBnzgBYaaEo2bxCBfmin7+XuqXYUIoAWkALN
	ucKbrJDg84jCDNZlcDb0HUB/+RllC3xgM0RTTtZb4/zSTl/fHcyGHzU=
X-Received: by 2002:a05:600c:a085:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bdb256837fmr101736665e9.22.1797837658961;
        Sun, 20 Dec 2026 23:20:58 -0800 (PST)
Received: from pumpkin ([213.122.47.161])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm9122235e9.3.2026.12.20.23.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:20:58 -0800 (PST)
Date: Mon, 21 Dec 2026 07:20:56 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 mmyangfl@gmail.com, horms@kernel.org, linux@armlinux.org.uk,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com,
 mail@tioan.org
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
Message-ID: <20261221072056.67f5ae08@pumpkin>
In-Reply-To: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
	<20261215064004.2133749-7-kyle.switch@motor-comm.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 14:40:04 +0800
Kyle Switch <kyle.switch@motor-comm.com> wrote:

> Add support for the Motorcomm YT922x family of Ethernet switches,
> which includes the YT9224 and YT9228. This patch only adds support
> for the YT9224; YT9228 is not supported yet.
> 
> This adds basic support for a working DSA switch, including
> .port_setup, .setup, .phylink_get_caps and .get_tag_protocol.
> Alongside the YT9224-specific additions, this touches shared yt921x
> code, so the blast radius on the existing YT921x path is called out
> below.
> 
> New functionality:
> - Add four dsa_switch_ops for the YT9224.
> - Implement a full phylink_mac_ops set (mac_config, mac_link_up,
>   mac_link_down, mac_select_pcs).
> - Add a new PCS driver in pcs-922x.c supporting SGMII, 1000BASE-X,
>   2500BASE-X and USXGMII.
> - Add two MDIO helpers, yt921x_intif_ext_read() and
>   yt921x_intif_ext_write().
> 
> Shared code changes (also used by the YT921x path):
> - Add YT921X_SPEED_5000 to the yt921x_speed enum and a SPEED_5000
>   case in ethtool_speed_to_yt921x().
> - Add an early return for YT9224 in yt921x_chip_detect(), skipping
>   the CHIP_MODE, EXTMODE.
...
> @@ -2254,6 +2260,11 @@ static void yt921x_dsa_teardown(struct dsa_switch *ds)
>  		yt921x_mbus_int_cleanup(priv);
>  }
>  
> +static bool yt921x_needs_extmode_check(u32 major)
> +{
> +	return (major == YT9224_MAJOR) ? false : true;

That shows a massive understanding of C

David
