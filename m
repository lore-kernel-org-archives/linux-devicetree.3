Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130745;
	b=vhsAOuvaVaNP2Tjr5AVL7OR/Jx1bLPQ01/KmhFB7MuobNovoYo9qcDj/q1tVIUXAncCQ
	 yczvyQr9N8EnMFevWzVlKzB+ZjDXleywPz28gD7iFYg3jp6hwbBK2LguXa0ywp2Y8WmGH
	 Kp1Zq6o0eLwaGxup4cCxwt5IM8NEnv1xelwxHlGTpA5q1MdQSdWkWLgMk7yYUU1ZUwicL
	 bWElB/Tl2b1XcpZJUebSFNfj0GdInzSvoyWcllQJfbuGKcrlqaHAG8p9rIw/kdP6Jbf9+
	 B9if7BstmWD+g74YblGvYiHS+e3Qt2dEalfEUCpZsHv1uty0zcoCts4CFITpSO3+W0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=xb8u/8DKjBCJuEeGUaXs55m/dcjjExtD1L/Nnhsiekk=;
	b=G2Q2vub8lv+MI8I2n14V/qzkitYXgTRP2wdmD63vmpIpAqsR0kEqV+VzdWc1bfuTh4TK
	 WfPjY4PrprNPjNRksFx3vwPo6lyIiIM+72asQPJf0kutcY7CWIjotKLpyot34IAh46tnl
	 AlttxPsW4WsadJxuGM4ffxX6GqJSvX76VIRna982C4ywQu1nBg7FaKc0hVDEazBrdyFe1
	 WOC8yVCaVG9XhS6ENnXwrtsCcTkyyZqdhJNawRf+EM5qJp8XgVracnPbFfX5x4zeGhXz2
	 PLvi41Mpq0JBkHAZELW7NiqBe9q0CZ55E0VAzzaekzqEVo0CZOoi3OOdeepvMAlHUtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=dvcABgWx;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA798606A334
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA798606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=dvcABgWx
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so6266999f8f.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130743; x=1796735543; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xb8u/8DKjBCJuEeGUaXs55m/dcjjExtD1L/Nnhsiekk=;
        b=dvcABgWxIhMbFO5JEJ7+SsN6STXRsYhnOqYfK2m+KejxlZAsn6XzeWNTIEoU//ClDj
         azizWFVvipjXgGdzaMTbuvJFkiLSG51JN0BaRPgDjSPNFnDxQ/Q4uxP9I3BQzf5/coGM
         PaqVKjH5Xm9Wotb1Qu3mYnZGOhvguggVxaV/Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130743; x=1796735543;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xb8u/8DKjBCJuEeGUaXs55m/dcjjExtD1L/Nnhsiekk=;
        b=vJsfV9sNEpIsiazb8JYXtqSzZEYcoMLMmU+lE3W/LUkWGSXw3992s1xio6gF1TRANU
         Md1wvuI0jgHJZW4qhj9Bwfzo1plxB19wWvZpRbVkJK2h59PXRjEbt0AZS2KHSZZy3K+M
         T8w9/x5yfdckQZVjjfinAoPCJ5zwUK/HgIsoVhf+WyigeJUkpdjYhUfRplC88SEHOcGl
         HUTREwi0YYmk4fmgk9bedK2i95iq1NkCRj43RcDoA0g15z7aMfe1tKPCDc34YTQJvnm7
         HhPLTVAVZ5sfoS2O0Pj5fGpp9jJ29vFmCgwt9h2QvDccWpWQJGmzpSweV+JoBqQy3Hpr
         MgTQ==
X-Forwarded-Encrypted: i=1; AL+hErFTXuWYqJM/qTXv8gUlsULUbX2Qv8efa5HV/D8QA0gZfy3GSMkpFzwS+lW+Y/uE7ubCEzjefRz09uz7@vger.kernel.org
X-Gm-Message-State: APuU4Z8hTGoP2W9h+76O5vnvIAYNHa/4Daede5uw8kBaLn9haRReVoYT
	/29FOIlrF53Eo302geVizSt2YNH270jNyoYx1TbKByRze2+0Hfx3D4Vze772nqkA3IQzL/k68Nk
	bI0K2wE0LzHczfMV28MbusDFAWkBdEY98qz3an49NLa7KX4RAxCp0appM
X-Gm-Gg: AZFdTZcx/QeRZlLLRWVuTHGubFJrGfXhmiOu+bL7NTeROsnt37FDPXzN7n6X9YSGEAN
	BPgLBwcc6uwl07n3dvKbBnIQtPZ8mFFRaLaM3yDqlctEJ4aHQduow5YV1UOCwgOqJ7PSigpJzEZ
	gPB/pGhvBINJ04bA6lWUuhOm9OeVisGlqf2X/lqfpYY/YH5uTPFACAWF0rWZkWPLiqJn2X3xO7v
	yhwdsuiJGPXbMRK1WgjlE1rfjbkM03fiSBE3jgXbHZroF7NsQnPVtolUuHc8IEMTsRgtYuBg3He
	PscemJK2LbJFon0tHhmHbX0L5T3W72lNppD88G6KGnoXU/TN+vCMLmsKi6AAjiq0p2VI7M5xG9P
	YJM09Nyrw4UpVsqIfd3RWppBbPl4KupHCw91SsVhdrvth7/N03Q7ESrC0MRo1xMEyyPWkOKGd/n
	rVX1ENHyXTztI/OU4i65Mjj+ovXalqUfVgoZglcxlVX7aqo22fyOl3qNB2AwlWThPFgJnwtgata
	nkDdqzVIKwo64MpOAJ3czjq6dX8DlJ9XIFuA90BJM8w88ptSjyqSG8vv+qoZteJp9A9tw7uvvAq
	yTyvG1l75XEJcOWbWsj8wC6HS8/jT9sm2dvgaBu/2E97bobuCuq7zdyAZPpvug==
X-Received: by 2002:a05:6000:4812:b0:4aa:8da8:4bbc with SMTP id ffacd0b85a97d-4abb5702827mr66058550f8f.36.1796130743088;
        Tue, 01 Dec 2026 05:12:23 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:22 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 1/6] ASoC: qcom: common: setup fe dais before be dais
Date: Tue,  1 Dec 2026 14:12:04 +0100
Message-ID: <20261201131212.161224-2-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

qcom_snd_parse_of() registers DAI links in the devicetree order of
the sound{} child nodes. q6routing wires static routes such as

    "MM_DL1" -> "MultiMedia1" -> "HDMI Mixer"

which need the frontend (MultiMediaN) widgets to exist before the
backend widgets that reference them. This is a latent ordering
bug: any devicetree or overlay that lists a backend node before
its matching frontend trips it with

  q6routing ...routing: ASoC: Failed to add route MM_DL1(*) -> [MultiMedia1] -> HDMI Mixer
  q6routing ...routing: ASoC: Failed to add route MM_DL2(*) -> [MultiMedia2] -> HDMI Mixer
  ...

and today it is easily triggered just by reordering the sound{}
children, or by an overlay that appends a backend link.

Iterate the children twice, frontends (no codec child) first and
backends (codec child) after, so frontend PCM DAIs are always
registered before the backends. Per-node setup is moved into a
new qcom_snd_setup_dai_link() helper so both passes are identical;
cards where every child has a codec child (non-DPCM) hit only the
second pass and see no change.

Fixes: c25e295cd77b ("ASoC: qcom: Add support to parse common audio device nodes")
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 sound/soc/qcom/common.c | 182 ++++++++++++++++++++++++----------------
 1 file changed, 109 insertions(+), 73 deletions(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index af5cacddf67d..372cf5d9813f 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -178,12 +178,104 @@ int qcom_snd_apply_dai_tdm_slots(struct snd_soc_pcm_runtime *rtd)
 }
 EXPORT_SYMBOL_GPL(qcom_snd_apply_dai_tdm_slots);
 
+static int qcom_snd_setup_dai_link(struct snd_soc_card *card,
+				   struct snd_soc_dai_link *link,
+				   struct device_node *np)
+{
+	struct device *dev = card->dev;
+	struct snd_soc_dai_link_component *dlc;
+	struct of_phandle_args args;
+	int ret;
+
+	dlc = devm_kzalloc_objs(dev, *dlc, 2);
+	if (!dlc)
+		return -ENOMEM;
+
+	link->cpus	= &dlc[0];
+	link->platforms	= &dlc[1];
+
+	link->num_cpus		= 1;
+	link->num_platforms	= 1;
+
+	ret = of_property_read_string(np, "link-name", &link->name);
+	if (ret) {
+		dev_err(dev, "error getting codec dai_link name\n");
+		return ret;
+	}
+
+	struct device_node *cpu __free(device_node) =
+		of_get_child_by_name(np, "cpu");
+	struct device_node *platform __free(device_node) =
+		of_get_child_by_name(np, "platform");
+	struct device_node *codec __free(device_node) =
+		of_get_child_by_name(np, "codec");
+
+	if (!cpu) {
+		dev_err(dev, "%s: Can't find cpu DT node\n", link->name);
+		return -EINVAL;
+	}
+
+	ret = snd_soc_of_get_dlc(cpu, &args, link->cpus, 0);
+	if (ret) {
+		dev_err_probe(dev, ret,
+			      "%s: error getting cpu dai name\n", link->name);
+		return ret;
+	}
+
+	link->id = args.args[0];
+
+	if (link->id >= LPASS_MAX_PORT) {
+		dev_err(dev, "%s: Invalid cpu dai id %d\n", link->name, link->id);
+		return -EINVAL;
+	}
+
+	if (platform) {
+		link->platforms->of_node = of_parse_phandle(platform,
+				"sound-dai",
+				0);
+		if (!link->platforms->of_node) {
+			dev_err(dev, "%s: platform dai not found\n", link->name);
+			return -EINVAL;
+		}
+	} else {
+		link->platforms->of_node = link->cpus->of_node;
+	}
+
+	if (codec) {
+		ret = snd_soc_of_get_dai_link_codecs(dev, codec, link);
+		if (ret < 0) {
+			dev_err_probe(dev, ret,
+				      "%s: codec dai not found\n", link->name);
+			return ret;
+		}
+
+		if (platform) {
+			/* DPCM backend */
+			link->no_pcm = 1;
+			link->ignore_pmdown_time = 1;
+		}
+	} else {
+		/* DPCM frontend */
+		link->codecs	 = &snd_soc_dummy_dlc;
+		link->num_codecs = 1;
+		link->dynamic = 1;
+	}
+
+	if (platform || !codec) {
+		/* DPCM */
+		link->ignore_suspend = 1;
+		link->nonatomic = 1;
+	}
+
+	link->stream_name = link->name;
+
+	return 0;
+}
+
 int qcom_snd_parse_of(struct snd_soc_card *card)
 {
 	struct device *dev = card->dev;
 	struct snd_soc_dai_link *link;
-	struct of_phandle_args args;
-	struct snd_soc_dai_link_component *dlc;
 	int ret, num_links;
 
 	ret = snd_soc_of_parse_card_name(card, "model");
@@ -233,88 +325,32 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 	card->num_links = num_links;
 	link = card->dai_link;
 
+	/* Register frontends first so q6routing can resolve BE targets. */
 	for_each_available_child_of_node_scoped(dev->of_node, np) {
-		dlc = devm_kzalloc_objs(dev, *dlc, 2);
-		if (!dlc)
-			return -ENOMEM;
-
-		link->cpus	= &dlc[0];
-		link->platforms	= &dlc[1];
-
-		link->num_cpus		= 1;
-		link->num_platforms	= 1;
-
-		ret = of_property_read_string(np, "link-name", &link->name);
-		if (ret) {
-			dev_err(dev, "error getting codec dai_link name\n");
-			return ret;
-		}
-
-		struct device_node *cpu __free(device_node) =
-			of_get_child_by_name(np, "cpu");
-		struct device_node *platform __free(device_node) =
-			of_get_child_by_name(np, "platform");
 		struct device_node *codec __free(device_node) =
 			of_get_child_by_name(np, "codec");
 
-		if (!cpu) {
-			dev_err(dev, "%s: Can't find cpu DT node\n", link->name);
-			return -EINVAL;
-		}
+		if (codec)
+			continue;
 
-		ret = snd_soc_of_get_dlc(cpu, &args, link->cpus, 0);
-		if (ret) {
-			dev_err_probe(dev, ret,
-				      "%s: error getting cpu dai name\n", link->name);
+		ret = qcom_snd_setup_dai_link(card, link, np);
+		if (ret)
 			return ret;
-		}
 
-		link->id = args.args[0];
-
-		if (link->id >= LPASS_MAX_PORT) {
-			dev_err(dev, "%s: Invalid cpu dai id %d\n", link->name, link->id);
-			return -EINVAL;
-		}
-
-		if (platform) {
-			link->platforms->of_node = of_parse_phandle(platform,
-					"sound-dai",
-					0);
-			if (!link->platforms->of_node) {
-				dev_err(dev, "%s: platform dai not found\n", link->name);
-				return -EINVAL;
-			}
-		} else {
-			link->platforms->of_node = link->cpus->of_node;
-		}
+		link++;
+	}
 
-		if (codec) {
-			ret = snd_soc_of_get_dai_link_codecs(dev, codec, link);
-			if (ret < 0) {
-				dev_err_probe(dev, ret,
-					      "%s: codec dai not found\n", link->name);
-				return ret;
-			}
+	for_each_available_child_of_node_scoped(dev->of_node, np) {
+		struct device_node *codec __free(device_node) =
+			of_get_child_by_name(np, "codec");
 
-			if (platform) {
-				/* DPCM backend */
-				link->no_pcm = 1;
-				link->ignore_pmdown_time = 1;
-			}
-		} else {
-			/* DPCM frontend */
-			link->codecs	 = &snd_soc_dummy_dlc;
-			link->num_codecs = 1;
-			link->dynamic = 1;
-		}
+		if (!codec)
+			continue;
 
-		if (platform || !codec) {
-			/* DPCM */
-			link->ignore_suspend = 1;
-			link->nonatomic = 1;
-		}
+		ret = qcom_snd_setup_dai_link(card, link, np);
+		if (ret)
+			return ret;
 
-		link->stream_name = link->name;
 		link++;
 	}
 
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
